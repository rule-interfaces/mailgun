import Byte
import Command
import Command_Interface
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import HTTP_Router_Multipart
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import JSON
import Mailgun
import Mailgun_Arguments
import Mailgun_Test_Support
import Model_Context_Protocol_Interface
import Model_Context_Protocol_Server
import Testing

@Suite
struct `Mailgun.API Tests` {}

extension `Mailgun.API Tests` {
    static func message() -> Mailgun.API.V3.Request.Messages {
        Mailgun.API.V3.Request.Messages(
            from: "Example <support@example.com>",
            to: ["person@example.com", "other@example.com"],
            subject: "Welcome",
            text: "Hello.",
            html: "<p>Hello.</p>",
            oTag: ["welcome", "onboarding"],
            oTracking: .no,
            oTrackingClicks: .htmlonly,
            oTrackingOpens: .yes,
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

    static func answering(_ text: String, status: IETF.RFC.`9110`.Status = .ok) -> Mailgun.API {
        Mailgun.API(sending: { _ in `Mailgun.API Tests`.answer(text, status: status) })
    }

    static func field(_ name: String, _ value: String) -> String {
        "--form-data-boundary\r\nContent-Disposition: form-data; name=\"\(name)\"\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\n\(value)\r\n"
    }
}

extension `Mailgun.API Tests` {
    @Test
    func `a send is a POST of the message as form data to the domain's messages, headers and variables under their prefixes`() throws {
        let call = Mailgun.API.Call.v3(.messages(domainName: "mg.example.com", `Mailgun.API Tests`.message()))
        let request = try Mailgun.API.router.request(for: call)

        #expect(try Mailgun.API.router.call(for: request) == call)
        #expect(request.method == .post)
        #expect(request.target.reference == "/v3/mg.example.com/messages")
        #expect(request.headers[.contentType].first?.text == "multipart/form-data; boundary=form-data-boundary")
        let field = `Mailgun.API Tests`.field
        #expect(
            `Mailgun.API Tests`.body(request)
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
    func `each attachment and inline file is a part of its own, and they read back in order`() throws {
        var message = `Mailgun.API Tests`.message()
        message.attachment = [
            .init(name: "one.txt", content: "First.".utf8.map(Byte.init(bitPattern:))),
            .init(name: "two.txt", content: "Second.".utf8.map(Byte.init(bitPattern:))),
        ]
        message.inline = [.init(name: "logo.png", content: "PICTURE".utf8.map(Byte.init(bitPattern:)))]
        let call = Mailgun.API.Call.v3(.messages(domainName: "mg.example.com", message))
        let request = try Mailgun.API.router.request(for: call)
        let body = `Mailgun.API Tests`.body(request)

        #expect(body.contains("filename=\"one.txt\"; name=\"attachment\""))
        #expect(body.contains("filename=\"two.txt\"; name=\"attachment\""))
        #expect(body.contains("filename=\"logo.png\"; name=\"inline\""))
        #expect(try Mailgun.API.router.call(for: request) == call)
    }

    @Test
    func `a validation is a GET under v4 with the address in the query`() throws {
        let call = Mailgun.API.Call.v4(.address(.validate(.get(.init(address: "person+tag@example.com")))))
        let request = try Mailgun.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v4/address/validate?address=person%2Btag@example.com")
        #expect(request.content == nil)
        #expect(try Mailgun.API.Laws.reads(call))
    }

    @Test
    func `a validation reads Mailgun's answer, with values it does not list and members it does not model`() async throws {
        let answer = #"""
            {"address":"person@example.com","did_you_mean":null,"engagement":{"engaging":false,"behavior":"disengaged","is_bot":false},
            "is_disposable_address":false,"is_role_address":true,"reason":["mailbox_does_not_exist","no_mx"],"result":"undeliverable",
            "risk":"very_high","root_address":null,"unlisted":1}
            """#

        let validation = try await `Mailgun.API Tests`.answering(answer).v4.address.validate.get(.init(address: "person@example.com"))

        #expect(validation.result == "undeliverable")
        #expect(validation.risk == "very_high")
        #expect(validation.isRoleAddress)
        #expect(validation.reason == ["mailbox_does_not_exist", "no_mx"])
        #expect(validation.engagement == Mailgun.Engagement(engaging: false, isBot: false, behavior: "disengaged"))
    }

    @Test
    func `an address in a suppression's path is one segment, and the call reads back`() throws {
        let retrieve = Mailgun.API.Call.v3(.unsubscribes(.get(domainName: "mg.example.com", address: "person+tag@example.com")))
        let delete = Mailgun.API.Call.v3(.bounces(.delete(domainName: "mg.example.com", address: "person+tag@example.com")))

        #expect(try Mailgun.API.router.request(for: retrieve).target.reference == "/v3/mg.example.com/unsubscribes/person+tag@example.com")
        #expect(try Mailgun.API.router.request(for: delete).method == .delete)
        #expect(try Mailgun.API.Laws.reads(retrieve))
        #expect(try Mailgun.API.Laws.reads(delete))
    }

    @Test
    func `a list is a GET with its page in the query, each member optional, and a clear is a DELETE of the whole table`() throws {
        let page = Mailgun.API.V3.Complaints.Request.ListQuery(limit: 10, page: "next", address: "a@example.com")
        let list = Mailgun.API.Call.v3(.complaints(.list(domainName: "mg.example.com", page)))
        let bare = Mailgun.API.Call.v3(.complaints(.list(domainName: "mg.example.com", .init())))
        let clear = Mailgun.API.Call.v3(.complaints(.clear(domainName: "mg.example.com")))

        #expect(try Mailgun.API.router.request(for: list).target.reference == "/v3/mg.example.com/complaints?limit=10&page=next&address=a@example.com")
        #expect(try Mailgun.API.router.request(for: bare).target.reference == "/v3/mg.example.com/complaints")
        #expect(try Mailgun.API.router.request(for: clear).target.reference == "/v3/mg.example.com/complaints")
        #expect(try Mailgun.API.router.request(for: clear).method == .delete)
        #expect(try Mailgun.API.Laws.reads(list))
        #expect(try Mailgun.API.Laws.reads(clear))
    }

    @Test
    func `unsubscribes are added as a JSON list of addresses, and a list reads Mailgun's page with its dates as text`() async throws {
        let add = Mailgun.API.Call.v3(.unsubscribes(.create(domainName: "mg.example.com", [Mailgun.Unsubscribe(address: "person@example.com", tags: ["newsletter"])])))
        let request = try Mailgun.API.router.request(for: add)

        #expect(request.method == .post)
        #expect(`Mailgun.API Tests`.body(request) == #"[{"address":"person@example.com","tags":["newsletter"]}]"#)
        #expect(try Mailgun.API.Laws.reads(add))

        let page = #"""
            {"items":[{"address":"person@example.com","tags":["*"],"created_at":"Fri, 21 Oct 2011 11:02:55 GMT"}],
            "paging":{"first":"https://api.mailgun.net/v3/mg.example.com/unsubscribes?limit=100",
            "next":"https://api.mailgun.net/v3/mg.example.com/unsubscribes?page=next&address=person%40example.com&limit=100"}}
            """#

        let listed = try await `Mailgun.API Tests`.answering(page).v3.unsubscribes.list(domainName: "mg.example.com", .init())

        #expect(listed.items == [Mailgun.Unsubscribe(address: "person@example.com", tags: ["*"], createdAt: "Fri, 21 Oct 2011 11:02:55 GMT")])
        #expect(listed.paging.next?.hasSuffix("page=next&address=person%40example.com&limit=100") == true)
        #expect(listed.paging.last == nil)
    }

    @Test
    func `a refusal keeps the status and Mailgun's message`() async throws {
        let mailgun = `Mailgun.API Tests`.answering(#"{"message":"Invalid private key"}"#, status: .unauthorized)

        await #expect(throws: Mailgun.Failure.refused(Mailgun.Error(message: "Invalid private key"), .unauthorized)) {
            _ = try await mailgun.v3.messages(domainName: "mg.example.com", `Mailgun.API Tests`.message())
        }
    }
}

extension `Mailgun.API Tests` {
    @Test
    func `the root built over the served fake keeps each message it was sent`() async throws {
        let sent = Interface::Interface.Recording<Mailgun.API.V3.Request.Messages>()
        let mailgun = Mailgun.API(sending: Mailgun.API.served(.holding(sent: sent)))

        let queued = try await mailgun.v3.messages(domainName: "mg.example.com", `Mailgun.API Tests`.message())

        #expect(sent.calls == [`Mailgun.API Tests`.message()])
        #expect(queued.id == "<1@mg.example.com>")
    }

    @Test
    func `the fake refuses a message without a body, with Mailgun's message, and keeps nothing`() async throws {
        let sent = Interface::Interface.Recording<Mailgun.API.V3.Request.Messages>()
        let mailgun = Mailgun.API(sending: Mailgun.API.served(.holding(sent: sent)))
        var message = `Mailgun.API Tests`.message()
        message.text = nil
        message.html = nil

        await #expect(throws: Mailgun.Failure.refused(Mailgun.Error(message: "Need at least one of 'text', 'html' or 'template' parameters specified"), .badRequest)) {
            _ = try await mailgun.v3.messages(domainName: "mg.example.com", message)
        }
        #expect(sent.calls.isEmpty)
    }

    @Test
    func `the served fake answers its tables as the fake does when called directly, a refusal included`() async throws {
        let held = Mailgun.API.holding(
            unsubscribes: [Mailgun.Unsubscribe(address: "person@example.com")],
            validations: [Mailgun.Validation(address: "person@example.com", isDisposableAddress: false, isRoleAddress: false, reason: [], result: "deliverable", risk: "low")]
        )
        let served = Mailgun.API(sending: Mailgun.API.served(held))

        let found = try await served.v3.unsubscribes.get(domainName: "mg.example.com", address: "person@example.com")
        let validation = try await served.v4.address.validate.get(.init(address: "person@example.com"))

        #expect(found == Mailgun.Unsubscribe(address: "person@example.com"))
        #expect(validation.result == "deliverable")
        await #expect(throws: Mailgun.Failure.refused(Mailgun.Error(message: "Address not found in bounces table"), .notFound)) {
            _ = try await served.v3.bounces.get(domainName: "mg.example.com", address: "person@example.com")
        }
    }

    @Test
    func `an operation the fake does not hold is unreachable`() async {
        await #expect(throws: Mailgun.Failure.unreachable) { _ = try await Mailgun.API.holding().v3.ips.get(ip: "192.0.2.1") }
    }

    @Test
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface::Interface.Recording<Mailgun.API.Call>()
        let mailgun = Mailgun.API(answering: Interface::Interface.Recorded(Mailgun.API.holding(), in: recording))

        _ = try await mailgun.v4.address.validate.get(.init(address: "person@example.com"))

        #expect(recording.calls == [.v4(.address(.validate(.get(.init(address: "person@example.com")))))])
    }
}

extension `Mailgun.API Tests` {
    @Test
    func `a call that does not arrive is unreachable and an answer that does not read is unreadable`() async throws {
        struct Down: Swift.Error {}
        let down = Mailgun.API(sending: { _ in throw Down() })
        let garbled = `Mailgun.API Tests`.answering("not JSON")

        await #expect(throws: Mailgun.Failure.unreachable) { _ = try await down.v4.address.validate.get(.init(address: "a@example.com")) }
        await #expect(throws: Mailgun.Failure.unreadable) { _ = try await garbled.v4.address.validate.get(.init(address: "a@example.com")) }
    }

    @Test
    func `a bounce reads with its code, error and date as text, and its removal reads with the address`() async throws {
        let bounce = #"{"address":"person@example.com","code":"550","error":"No such mailbox","created_at":"Fri, 21 Oct 2011 11:02:55 GMT"}"#
        let removal = #"{"address":"person@example.com","message":"Bounced address has been removed"}"#

        let read = try await `Mailgun.API Tests`.answering(bounce).v3.bounces.get(domainName: "mg.example.com", address: "person@example.com")
        let removed = try await `Mailgun.API Tests`.answering(removal).v3.bounces.delete(domainName: "mg.example.com", address: "person@example.com")

        #expect(read == Mailgun.Bounce(address: "person@example.com", code: "550", error: "No such mailbox", createdAt: "Fri, 21 Oct 2011 11:02:55 GMT"))
        #expect(removed == Mailgun.Removal(message: "Bounced address has been removed", address: "person@example.com"))
    }

    @Test
    func `a complaint reads with its date as text`() async throws {
        let answer = #"{"address":"person@example.com","created_at":"Fri, 21 Oct 2011 11:02:55 GMT"}"#

        let read = try await `Mailgun.API Tests`.answering(answer).v3.complaints.get(domainName: "mg.example.com", address: "person@example.com")

        #expect(read == Mailgun.Complaint(address: "person@example.com", createdAt: "Fri, 21 Oct 2011 11:02:55 GMT"))
    }
}

extension `Mailgun.API Tests` {
    actor Wire {
        var sent: [HTTP.Router.Request] = []

        func add(_ request: HTTP.Router.Request) {
            sent.append(request)
        }
    }

    static func mailgun(answering text: String, on wire: Wire) -> Mailgun.API {
        Mailgun.API(sending: { request in
            await wire.add(request)
            return `Mailgun.API Tests`.answer(text)
        })
    }

    static let arguments = #"{"domain_name":"mg.example.com","request":{"from":"support@example.com","to":["person@example.com"],"subject":"Welcome","text":"Hello."}}"#

    static let validation = #"{"address":"person@example.com","is_disposable_address":false,"is_role_address":false,"reason":[],"result":"deliverable","risk":"low"}"#
}

extension `Mailgun.API Tests` {
    @Test
    func `the generated contract is offered as MCP tools, without the two calls that need a file`() {
        let api = Mailgun.API(sending: { _ in throw CancellationError() })
        let names = ModelContextProtocol.Server.Tool.tools(of: api).map(\.definition.name)

        #expect(names.count == 291)
        #expect(Set(names).count == names.count)
        #expect(names.contains("v3_messages"))
        #expect(names.contains("v4_address_validate_get"))
        #expect(!names.contains { $0.lowercased().contains("mime") })
    }

    @Test
    func `the generated contract is offered as subcommands, one for each version`() {
        let api = Mailgun.API(sending: { _ in throw CancellationError() })

        #expect(Command.Invocation.subcommands(of: api).map(\.name).sorted() == ["v1", "v2", "v3", "v4", "v5"])
    }

    @Test
    func `a tool reads the arguments of a call with a form and sends it`() async throws {
        let wire = Wire()
        let api = Self.mailgun(answering: #"{"id":"<1@mg.example.com>","message":"Queued. Thank you."}"#, on: wire)
        let tool = try #require(ModelContextProtocol.Server.Tool.tools(of: api).first { $0.definition.name == "v3_messages" })

        let result = await tool.call(try JSON.parse(Self.arguments))

        let request = try #require(await wire.sent.first)
        #expect(request.method == .post)
        #expect(request.target.reference == "/v3/mg.example.com/messages")
        #expect(Self.body(request).contains("name=\"subject\""))
        #expect(Self.body(request).contains("\r\n\r\nWelcome\r\n"))
        #expect(result.structuredContent != nil)
    }

    @Test
    func `a subcommand reads the arguments of a call with a query and sends it`() async throws {
        let wire = Wire()
        let api = Self.mailgun(answering: Self.validation, on: wire)
        let arguments = ["v4", "address", "validate", "get", "--query", #"{"address":"person@example.com"}"#]

        let answer = try await Command.Invocation.parse(arguments, of: api, name: "mailgun").run()

        let request = try #require(await wire.sent.first)
        #expect(request.method == .get)
        #expect(request.target.reference == "/v4/address/validate?address=person@example.com")
        #expect(try JSON.parse(answer) == (try JSON.parse(Self.validation)))
    }
}
