import Byte
import Command
import Command_Interface
import Email
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import MCP
import MCP_Interface
import Mailgun
import Mailgun_Test_Support
import Testing

extension Mailgun.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Mailgun.API.Test {
    static func address(_ text: String) throws -> Email.Address {
        try Email.Address(text)
    }

    static func message() throws -> Mailgun.Message {
        Mailgun.Message(
            from: try address("Point-Free <support@pointfree.co>"),
            to: [try address("person@example.com"), try address("other@example.com")],
            subject: "Welcome",
            text: "Hello.",
            html: "<p>Hello.</p>",
            tags: ["welcome", "onboarding"],
            tracking: false,
            clicks: .html,
            opens: true,
            headers: [Mailgun.Message.Header(name: "List-Unsubscribe", value: "<mailto:unsub@pointfree.co>")]
        )
    }

    static func body(_ request: HTTP.Router.Request) -> String {
        String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
    }
}

extension Mailgun.API.Test.Unit {
    @Test
    func `a send is printed as a POST of the message as a form to the domain's messages`() throws {
        let call = Mailgun.API.Call.messages(.send(domain: "mg.pointfree.co", try Mailgun.API.Test.message()))
        let request = try Mailgun.API.router.request(for: call)

        #expect(try Mailgun.API.router.call(for: request) == call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v3/mg.pointfree.co/messages")
        #expect(request.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
        #expect(
            Mailgun.API.Test.body(request)
                == "from=Point-Free+%3Csupport%40pointfree.co%3E&to=person%40example.com&to=other%40example.com&subject=Welcome"
                + "&text=Hello.&html=%3Cp%3EHello.%3C%2Fp%3E&o%3Atag=welcome&o%3Atag=onboarding&o%3Atracking=no"
                + "&o%3Atracking-clicks=htmlonly&o%3Atracking-opens=yes&h%3AList-Unsubscribe=%3Cmailto%3Aunsub%40pointfree.co%3E"
        )
        #expect(try Mailgun.API.Laws.reads(call))
    }

    @Test
    func `an unsubscribe is printed as a POST of a JSON list to the domain's unsubscribes`() throws {
        let call = Mailgun.API.Call.unsubscribes(.add(domain: "mg.pointfree.co", [Mailgun.Unsubscribe(address: try Mailgun.API.Test.address("person@example.com"), tags: ["newsletter"])]))
        let request = try Mailgun.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v3/mg.pointfree.co/unsubscribes")
        #expect(Mailgun.API.Test.body(request) == #"[{"address":"person@example.com","tags":["newsletter"]}]"#)
        #expect(try Mailgun.API.Laws.reads(call))
    }

    @Test
    func `a validation is printed as a POST of the address as a form`() throws {
        let call = Mailgun.API.Call.validations(.validate(try Mailgun.API.Test.address("person@example.com")))
        let request = try Mailgun.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v4/address/validate")
        #expect(Mailgun.API.Test.body(request) == "address=person%40example.com")
        #expect(try Mailgun.API.Laws.reads(call))
    }

    @Test
    func `a validation reads Mailgun's answer`() async throws {
        let answer = #"{"address":"person@example.com","is_disposable_address":false,"is_role_address":false,"reason":["mailbox_does_not_exist"],"result":"undeliverable","risk":"high","engine":"v2"}"#
        let validations = Mailgun.Validations(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: answer.utf8.map(Byte.init(bitPattern:)))
        })

        let validation = try await validations.validate(try Mailgun.API.Test.address("person@example.com"))

        #expect(validation.result == .undeliverable)
        #expect(validation.risk == .high)
        #expect(validation.reason == ["mailbox_does_not_exist"])
    }

    @Test
    func `the MCP tools of the root are named by the path to each operation`() {
        let tools = MCP.Server.Tool.tools(of: Mailgun.API.holding())

        #expect(tools.map(\.definition.name) == ["messages_send", "unsubscribes_add", "validations_validate"])
    }

    @Test
    func `the subcommands of a contract are named by its operations`() {
        #expect(Command.Invocation.subcommands(of: Mailgun.Messages.holding(.init())).map(\.name) == ["send"])
    }

    @Test
    func `a refusal is the status Mailgun answered`() async throws {
        let messages = Mailgun.Messages(sending: { _ in HTTP.Router.Response(status: .unauthorized) })

        await #expect(throws: Mailgun.Failure.refused(.unauthorized)) {
            try await messages.send(domain: "mg.pointfree.co", try Mailgun.API.Test.message())
        }
    }
}

extension Mailgun.API.Test.Integration {
    @Test
    func `the root built over the served fake keeps each message it was sent`() async throws {
        let sent = Interface::Interface.Recording<Mailgun.Message>()
        let mailgun = Mailgun.API(sending: Mailgun.API.served(.holding(sent: sent)))

        let queued = try await mailgun.messages.send(domain: "mg.pointfree.co", try Mailgun.API.Test.message())

        #expect(sent.calls == [try Mailgun.API.Test.message()])
        #expect(queued.id == "<1@mg.pointfree.co>")
    }

    @Test
    func `the fake refuses a message without a body and keeps nothing`() async throws {
        let sent = Interface::Interface.Recording<Mailgun.Message>()
        let mailgun = Mailgun.API(sending: Mailgun.API.served(.holding(sent: sent)))
        var message = try Mailgun.API.Test.message()
        message.text = nil
        message.html = nil

        await #expect(throws: Mailgun.Failure.refused(.badRequest)) {
            try await mailgun.messages.send(domain: "mg.pointfree.co", message)
        }
        #expect(sent.isEmpty)
    }

    @Test
    func `each call through the served fake ends as the fake called directly`() async throws {
        let person = try Mailgun.API.Test.address("person@example.com")
        let mailgun = Mailgun.API.holding(validations: [Mailgun.Validation(address: person, result: .deliverable, risk: .low)])

        #expect(
            await Mailgun.API.Laws.answers(
                Mailgun.Messages.Send.self,
                .init(domain: "mg.pointfree.co", message: try Mailgun.API.Test.message()),
                at: \.messages,
                as: mailgun
            )
        )
        #expect(
            await Mailgun.API.Laws.answers(
                Mailgun.Unsubscribes.Add.self,
                .init(domain: "mg.pointfree.co", unsubscribes: [Mailgun.Unsubscribe(address: person)]),
                at: \.unsubscribes,
                as: mailgun
            )
        )
        #expect(await Mailgun.API.Laws.answers(Mailgun.Validations.Validate.self, .init(address: person), at: \.validations, as: mailgun))
    }

    @Test
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface::Interface.Recording<Mailgun.API.Call>()
        let mailgun = Mailgun.API(answering: Interface::Interface.Recorded(Mailgun.API.holding(), in: recording))
        let person = try Mailgun.API.Test.address("person@example.com")

        _ = try await mailgun.validations.validate(person)

        #expect(recording.calls == [.validations(.validate(person))])
    }
}
