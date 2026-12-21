#if HTTPClient
    import Byte
    import Email
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Interface
    import Interface_Test_Support
    import Mailgun
    import Mailgun_HTTP_Client
    import Mailgun_Test_Support
    import Synchronization
    import Testing

    extension Mailgun.Key {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Mailgun.Key.Test.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `the client sends to the region's origin with Basic credentials, and the router reads the request back`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let sent = Interface::Interface.Recording<Mailgun.Message>()
            let fake = Mailgun.API.holding(sent: sent)
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await HTTP.answer(request, with: fake)
            }
            let mailgun = Mailgun.API(over: try Mailgun.client(key: "key-secret", region: .eu, over: network))
            let message = Mailgun.Message(
                from: try Email.Address("support@example.com"),
                to: [try Email.Address("person@example.com")],
                subject: "Welcome",
                text: "Hello."
            )

            _ = try await mailgun.messages.send(domain: try Domain("mg.example.com"), message)

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.eu.mailgun.net/v3/mg.example.com/messages")
            #expect(request.headers[.authorization].first?.text == "Basic YXBpOmtleS1zZWNyZXQ=")
            #expect(sent.calls == [message])
        }
    }
#endif
