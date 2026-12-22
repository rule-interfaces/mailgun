import Byte
import Command
import Command_Interface
import Email
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_5322
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import Mailgun
import Mailgun_Test_Support
import Model_Context_Protocol_Interface
import Model_Context_Protocol_Server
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

    static func domain() throws -> Domain {
        try Domain("mg.example.com")
    }

    static func message() throws -> Mailgun.Message {
        Mailgun.Message(
            from: try address("Example <support@example.com>"),
            to: [try address("person@example.com"), try address("other@example.com")],
            subject: "Welcome",
            text: "Hello.",
            html: "<p>Hello.</p>",
            tags: ["welcome", "onboarding"],
            tracking: .disabled,
            clicks: .html,
            opens: .enabled,
            headers: ["List-Unsubscribe": "<mailto:unsubscribe@example.com>"],
            variables: ["user": "42"]
        )
    }

    static func body(_ request: HTTP.Router.Request) -> String {
        String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func answer(_ text: String, status: IETF.RFC.`9110`.Status = .ok) -> HTTP.Router.Response {
        HTTP.Router.Response(status: status, headers: [], content: text.utf8.map(Byte.init(bitPattern:)))
    }

    static func field(_ name: String, _ value: String) -> String {
        "--form-data-boundary\r\nContent-Disposition: form-data; name=\"\(name)\"\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\n\(value)\r\n"
    }
}

extension Mailgun.API.Test.Unit {
    @Test
    func `a send is a POST of the message as form data to the domain's messages, a field for each value`() throws {
        let call = Mailgun.API.Call.messages(.send(domain: try Mailgun.API.Test.domain(), try Mailgun.API.Test.message()))
        let request = try Mailgun.API.router.request(for: call)

        #expect(try Mailgun.API.router.call(for: request) == call)
        #expect(request.method == .post)
        #expect(request.target.reference == "/v3/mg.example.com/messages")
        #expect(request.headers[.contentType].first?.text == "multipart/form-data; boundary=form-data-boundary")
        let field = Mailgun.API.Test.field
        #expect(
            Mailgun.API.Test.body(request)
                == field("from", "Example <support@example.com>") + field("to", "person@example.com") + field("to", "other@example.com")
                + field("subject", "Welcome") + field("text", "Hello.") + field("html", "<p>Hello.</p>")
                + field("o:tag", "welcome") + field("o:tag", "onboarding") + field("o:tracking", "no")
                + field("o:tracking-clicks", "htmlonly") + field("o:tracking-opens", "yes")
                + field("h:List-Unsubscribe", "<mailto:unsubscribe@example.com>") + field("v:user", "42")
                + "--form-data-boundary--\r\n"
        )
        #expect(try Mailgun.API.Laws.reads(call))
    }

    @Test
    func `a validation is a GET with the address in the query`() throws {
        let call = Mailgun.API.Call.validations(.validate(try Mailgun.API.Test.address("person+tag@example.com")))
        let request = try Mailgun.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v4/address/validate?address=person%2Btag@example.com")
        #expect(request.content == nil)
        #expect(try Mailgun.API.Laws.reads(call))
    }

    @Test(.timeLimit(.minutes(1)))
    func `a validation reads Mailgun's answer, with values it does not list and members it does not model`() async throws {
        let answer = #"""
            {"address":"person@example.com","did_you_mean":null,"engagement":{"engaging":false,"behavior":"disengaged","is_bot":false},
            "is_disposable_address":false,"is_role_address":true,"reason":["mailbox_does_not_exist","no_mx"],"result":"undeliverable",
            "risk":"very_high","root_address":null,"last_seen":1700000000}
            """#
        let validations = Mailgun.Validations(sending: { _ in Mailgun.API.Test.answer(answer) })

        let validation = try await validations.validate(try Mailgun.API.Test.address("person@example.com"))

        #expect(validation.result == .undeliverable)
        #expect(validation.risk == "very_high")
        #expect(validation.isRoleAddress)
        #expect(validation.reason == ["mailbox_does_not_exist", "no_mx"])
        #expect(validation.engagement == Mailgun.Validation.Engagement(engaging: false, behavior: "disengaged"))
    }

    @Test
    func `an address in a suppression's path is one segment, and the call reads back`() throws {
        let domain = try Mailgun.API.Test.domain()
        let person = try Mailgun.API.Test.address("person+tag@example.com")
        let retrieve = Mailgun.API.Call.suppressions(.unsubscribes(.retrieve(domain: domain, address: person)))
        let delete = Mailgun.API.Call.suppressions(.bounces(.delete(domain: domain, address: person)))

        #expect(try Mailgun.API.router.request(for: retrieve).target.reference == "/v3/mg.example.com/unsubscribes/person+tag@example.com")
        #expect(try Mailgun.API.router.request(for: delete).method == .delete)
        #expect(try Mailgun.API.Laws.reads(retrieve))
        #expect(try Mailgun.API.Laws.reads(delete))
    }

    @Test
    func `a list is a GET with its page in the query, and a clear is a DELETE of the whole table`() throws {
        let domain = try Mailgun.API.Test.domain()
        let page = Mailgun.Suppressions.Page(limit: 10, page: .next, address: try Mailgun.API.Test.address("a@example.com"))
        let list = Mailgun.API.Call.suppressions(.complaints(.list(domain: domain, page)))
        let clear = Mailgun.API.Call.suppressions(.complaints(.clear(domain: domain)))

        #expect(try Mailgun.API.router.request(for: list).target.reference == "/v3/mg.example.com/complaints?limit=10&page=next&address=a@example.com")
        #expect(try Mailgun.API.router.request(for: clear).target.reference == "/v3/mg.example.com/complaints")
        #expect(try Mailgun.API.router.request(for: clear).method == .delete)
        #expect(try Mailgun.API.Laws.reads(list))
        #expect(try Mailgun.API.Laws.reads(clear))
    }

    @Test(.timeLimit(.minutes(1)))
    func `unsubscribes are added as a JSON list, and a list reads Mailgun's page with its dates`() async throws {
        let domain = try Mailgun.API.Test.domain()
        let person = try Mailgun.API.Test.address("person@example.com")
        let add = Mailgun.API.Call.suppressions(.unsubscribes(.add(domain: domain, [Mailgun.Unsubscribe(address: person, tags: ["newsletter"])])))
        let request = try Mailgun.API.router.request(for: add)

        #expect(request.method == .post)
        #expect(Mailgun.API.Test.body(request) == #"[{"address":"person@example.com","tags":["newsletter"]}]"#)
        #expect(try Mailgun.API.Laws.reads(add))

        let page = #"""
            {"items":[{"address":"person@example.com","tags":["*"],"created_at":"Fri, 21 Oct 2011 11:02:55 GMT"}],
            "paging":{"first":"https://api.mailgun.net/v3/mg.example.com/unsubscribes?limit=100",
            "next":"https://api.mailgun.net/v3/mg.example.com/unsubscribes?page=next&address=person%40example.com&limit=100"}}
            """#
        let unsubscribes = Mailgun.Unsubscribes(sending: { _ in Mailgun.API.Test.answer(page) })

        let listed = try await unsubscribes.list(domain: domain, Mailgun.Suppressions.Page())

        #expect(listed.items == [Mailgun.Unsubscribe(address: person, created: IETF.RFC.`5322`.DateTime(secondsSinceEpoch: 1_319_194_975))])
        #expect(listed.paging.next?.description.hasSuffix("page=next&address=person%40example.com&limit=100") == true)
    }

    @Test(.timeLimit(.minutes(1)))
    func `a refusal keeps the status and Mailgun's message`() async throws {
        let messages = Mailgun.Messages(sending: { _ in Mailgun.API.Test.answer(#"{"message":"Invalid private key"}"#, status: .unauthorized) })

        await #expect(throws: Mailgun.Failure.refused(Mailgun.Error(message: "Invalid private key"), .unauthorized)) {
            try await messages.send(domain: try Mailgun.API.Test.domain(), try Mailgun.API.Test.message())
        }
    }

    @Test
    func `the MCP tools of the root are named by the path to each operation`() {
        let tools = ModelContextProtocol.Server.Tool.tools(of: Mailgun.API.holding()).map(\.definition.name)

        #expect(tools.first == "messages_send")
        #expect(tools.contains("suppressions_unsubscribes_retrieve"))
        #expect(tools.contains("suppressions_complaints_clear"))
        #expect(tools.last == "validations_validate")
        #expect(tools.count == 17)
    }

    @Test
    func `the subcommands of a contract are named by its operations`() {
        #expect(Command.Invocation.subcommands(of: Mailgun.Bounces.holding([])).map(\.name) == ["list", "retrieve", "add", "delete", "clear"])
    }
}

extension Mailgun.API.Test.Integration {
    @Test(.timeLimit(.minutes(1)))
    func `the root built over the served fake keeps each message it was sent`() async throws {
        let sent = Interface::Interface.Recording<Mailgun.Message>()
        let mailgun = Mailgun.API(sending: Mailgun.API.served(.holding(sent: sent)))

        let queued = try await mailgun.messages.send(domain: try Mailgun.API.Test.domain(), try Mailgun.API.Test.message())

        #expect(sent.calls == [try Mailgun.API.Test.message()])
        #expect(queued.id == "<1@mg.example.com>")
    }

    @Test(.timeLimit(.minutes(1)))
    func `the fake refuses a message without a body, with Mailgun's message, and keeps nothing`() async throws {
        let sent = Interface::Interface.Recording<Mailgun.Message>()
        let mailgun = Mailgun.API(sending: Mailgun.API.served(.holding(sent: sent)))
        var message = try Mailgun.API.Test.message()
        message.text = nil
        message.html = nil

        await #expect(throws: Mailgun.Failure.refused(Mailgun.Error(message: "Need at least one of 'text', 'html' or 'template' parameters specified"), .badRequest)) {
            try await mailgun.messages.send(domain: try Mailgun.API.Test.domain(), message)
        }
        #expect(sent.calls.isEmpty)
    }

    @Test(.timeLimit(.minutes(1)))
    func `each call through the served fake ends as the fake called directly, a refusal included`() async throws {
        let domain = try Mailgun.API.Test.domain()
        let person = try Mailgun.API.Test.address("person@example.com")
        let mailgun = Mailgun.API.holding(
            unsubscribes: [Mailgun.Unsubscribe(address: person)],
            validations: [Mailgun.Validation(address: person, result: .deliverable, risk: .low)]
        )
        var unwritten = try Mailgun.API.Test.message()
        unwritten.text = nil
        unwritten.html = nil
        let root = Interface::Interface.Path<Mailgun.API, Mailgun.API>.root
        let suppressions = root.appending(Mailgun.API.Structure.suppressions.self)

        #expect(
            await Mailgun.API.Laws.answers(
                Mailgun.Messages.Send.self,
                .init(domain: domain, unwritten),
                at: root.appending(Mailgun.API.Structure.messages.self),
                as: mailgun
            )
        )
        #expect(
            await Mailgun.API.Laws.answers(
                Mailgun.Unsubscribes.Retrieve.self,
                .init(domain: domain, address: person),
                at: suppressions.appending(Mailgun.Suppressions.API.Structure.unsubscribes.self),
                as: mailgun
            )
        )
        #expect(
            await Mailgun.API.Laws.answers(
                Mailgun.Bounces.Retrieve.self,
                .init(domain: domain, address: person),
                at: suppressions.appending(Mailgun.Suppressions.API.Structure.bounces.self),
                as: mailgun
            )
        )
        #expect(
            await Mailgun.API.Laws.answers(Mailgun.Validations.Validate.self, .init(person), at: root.appending(Mailgun.API.Structure.validations.self), as: mailgun)
        )
    }

    @Test(.timeLimit(.minutes(1)))
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface::Interface.Recording<Mailgun.API.Call>()
        let mailgun = Mailgun.API(answering: Interface::Interface.Recorded(Mailgun.API.holding(), in: recording))
        let person = try Mailgun.API.Test.address("person@example.com")

        _ = try await mailgun.validations.validate(person)

        #expect(recording.calls == [.validations(.validate(person))])
    }
}
