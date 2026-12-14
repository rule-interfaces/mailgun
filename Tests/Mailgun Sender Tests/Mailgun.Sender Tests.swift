#if Email
    import Byte
    import Email
    import HTTP
    import HTTP_Client
    import IETF_RFC_5322
    import IETF_RFC_9110
    import Mailgun_Sender
    import Synchronization
    import Testing

    @Suite
    struct `Mailgun.Sender Tests` {
        final class Seen: Sendable {
            let requests = Mutex<[IETF.RFC.`9110`.Message.Request<[Byte]>]>([])
        }

        static func answering(_ code: Int, into seen: Seen) -> HTTP.Client {
            HTTP.Client { request throws(HTTP.Client.Error) in
                seen.requests.withLock { $0.append(request) }
                let body = #"{"id":"<1@mg.example.com>","message":"Queued. Thank you."}"#
                return IETF.RFC.`9110`.Message.Response(status: .init(code), headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
        }

        static func body(_ seen: Seen) throws -> String {
            let request = try #require(seen.requests.withLock { $0.first })
            return String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `a letter with text and HTML is posted to the domain as form data with both bodies`() async throws {
            let letter = try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                subject: "Code: 1234",
                text: "Hello.",
                html: "<p>Hello.</p>",
                date: IETF.RFC.`5322`.DateTime(secondsSinceEpoch: 1_609_459_200)
            )
            let seen = Seen()

            try await Mailgun.Sender(key: "key-secret", domain: try Domain("mg.example.com"), client: Self.answering(200, into: seen)).send(letter)

            let request = try #require(seen.requests.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.mailgun.net/v3/mg.example.com/messages")
            let body = try Self.body(seen)
            #expect(body.contains("name=\"from\"\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\nsupport@example.com\r\n"))
            #expect(body.contains("\r\n\r\nCode: 1234\r\n"))
            #expect(body.contains("name=\"html\"\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\n<p>Hello.</p>\r\n"))
        }

        @Test
        func `an answer outside 2xx leaves the letter undelivered`() async throws {
            let letter = try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                subject: "Code: 1234",
                text: "Hello.",
                date: IETF.RFC.`5322`.DateTime(secondsSinceEpoch: 1_609_459_200)
            )

            await #expect(throws: Email.Undelivered.self) {
                try await Mailgun.Sender(key: "key-secret", domain: try Domain("mg.example.com"), client: Self.answering(401, into: Seen())).send(letter)
            }
        }
    }
#endif
