#if Mail
    import Byte
    import Email
    import HTTP
    import HTTP_Client
    import IETF_RFC_2045
    import IETF_RFC_2046
    import IETF_RFC_2183
    import IETF_RFC_5322
    import IETF_RFC_9110
    import Mail
    import Mailgun_Sender
    import Synchronization
    import Testing

    @Suite
    struct `Mail.Sender Tests` {
        final class Seen: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let requests = Mutex<[IETF.RFC.`9110`.Message.Request<[Byte]>]>([])
        }

        static func answering(_ code: Int, into seen: Seen) -> HTTP.Client {
            HTTP.Client { request throws(HTTP.Client.Error) in
                seen.requests.withLock { $0.append(request) }
                let body = #"{"id":"<1@mg.example.com>","message":"Queued. Thank you."}"#
                return IETF.RFC.`9110`.Message.Response(status: .init(code), headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
        }

        static func sender(_ code: Int, into seen: Seen) throws -> Mail.Sender {
            .mailgun(key: "key-secret", domain: try Domain("mg.example.com"), client: answering(code, into: seen), pacing: .zero)
        }

        static func failure(_ letter: Email, answering code: Int) async throws -> Mail.Undelivered? {
            let sender = try sender(code, into: Seen())
            do throws(Mail.Undelivered) {
                try await sender.send(letter)
                return nil
            } catch {
                return error
            }
        }

        static func body(_ request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        static func field(_ name: String, _ value: String) -> String {
            "--form-data-boundary\r\nContent-Disposition: form-data; name=\"\(name)\"\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\n\(value)\r\n"
        }

        static let date = IETF.RFC.`5322`.DateTime(secondsSinceEpoch: 1_609_459_200)

        static func letter(subject: String = "Code: 1234") throws -> Email {
            try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                subject: subject,
                text: "Hello.",
                html: "<p>Hello.</p>",
                date: date
            )
        }

        @Test
        func `a letter is posted to the domain with its text, HTML and date`() async throws {
            let seen = Seen()

            try await Self.sender(200, into: seen).send(Self.letter())

            let request = try #require(seen.requests.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.mailgun.net/v3/mg.example.com/messages")
            let field = Self.field
            #expect(
                Self.body(request)
                    == field("from", "support@example.com") + field("to", "person@example.com") + field("subject", "Code: 1234")
                    + field("text", "Hello.") + field("html", "<p>Hello.</p>") + field("h:Date", "Fri, 01 Jan 2021 00:00:00 +0000")
                    + "--form-data-boundary--\r\n"
            )
        }

        @Test
        func `an attachment in a multipart body is posted as a file`() async throws {
            var attachment = IETF.RFC.`2046`.BodyPart.Headers()
            attachment.contentDisposition = .attachment(filename: try IETF.RFC.`2183`.Filename("note.txt"))
            attachment.contentType = try IETF.RFC.`2045`.ContentType("text/plain")
            let multipart = try IETF.RFC.`2046`.Multipart(
                subtype: .mixed,
                parts: [
                    .init(headers: .init(contentType: .textPlainUTF8), content: .init("Hello.")),
                    .init(headers: attachment, content: .init("Attached.")),
                ],
                boundary: IETF.RFC.`2046`.Boundary("mixed-boundary")
            )
            let letter = try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                date: Self.date,
                subject: "Files",
                body: .multipart(multipart)
            )
            let seen = Seen()

            try await Self.sender(200, into: seen).send(letter)

            let body = Self.body(try #require(seen.requests.withLock { $0.first }))
            #expect(body.contains("filename=\"note.txt\"; name=\"attachment\""))
            #expect(body.contains("\r\n\r\nAttached.\r\n"))
        }

        static func letter(_ body: Email.Body) throws -> Email {
            try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                date: date,
                subject: "Body",
                body: body
            )
        }

        @Test
        func `a US-ASCII letter of only HTML or only text is posted with that one body`() async throws {
            let seen = Seen()
            let sender = try Self.sender(200, into: seen)

            try await sender.send(Self.letter(.html("<p>Hello.</p>".utf8.map(Byte.init(bitPattern:)), charset: .usASCII)))
            try await sender.send(Self.letter(.text("Hello.".utf8.map(Byte.init(bitPattern:)), charset: .usASCII)))

            let bodies = seen.requests.withLock { $0.map(Self.body) }
            #expect(bodies.count == 2)
            let field = Self.field
            let head = field("from", "support@example.com") + field("to", "person@example.com") + field("subject", "Body")
            let tail = field("h:Date", "Fri, 01 Jan 2021 00:00:00 +0000") + "--form-data-boundary--\r\n"
            #expect(bodies[0] == head + field("html", "<p>Hello.</p>") + tail)
            #expect(bodies[1] == head + field("text", "Hello.") + tail)
        }

        @Test
        func `a multipart body inside another is read to its text and its Base64 HTML`() async throws {
            let nested =
                "--inner\r\nContent-Type: text/plain\r\n\r\nHello.\r\n"
                + "--inner\r\nContent-Type: text/html; charset=US-ASCII\r\nContent-Transfer-Encoding: base64\r\n\r\nPHA+SGVsbG8uPC9wPg==\r\n--inner--\r\n"
            let multipart = try IETF.RFC.`2046`.Multipart(
                subtype: .mixed,
                parts: [
                    .init(headers: .init(contentType: try IETF.RFC.`2045`.ContentType("multipart/alternative; boundary=inner")), content: .init(nested))
                ],
                boundary: IETF.RFC.`2046`.Boundary("outer")
            )
            let seen = Seen()

            try await Self.sender(200, into: seen).send(Self.letter(.multipart(multipart)))

            let body = Self.body(try #require(seen.requests.withLock { $0.first }))
            let field = Self.field
            #expect(
                body
                    == field("from", "support@example.com") + field("to", "person@example.com") + field("subject", "Body")
                    + field("text", "Hello.") + field("html", "<p>Hello.</p>") + field("h:Date", "Fri, 01 Jan 2021 00:00:00 +0000")
                    + "--form-data-boundary--\r\n"
            )
        }

        @Test
        func `a part's bytes are posted as they are, whichever transfer encoding it is mailed in`() async throws {
            for encoding in [IETF.RFC.`2045`.ContentTransferEncoding.base64, .quotedPrintable, .eightBit] {
                var note = IETF.RFC.`2046`.BodyPart.Headers(contentTransferEncoding: encoding)
                note.contentDisposition = .attachment(filename: try IETF.RFC.`2183`.Filename("note.txt"))
                let multipart = try IETF.RFC.`2046`.Multipart(
                    subtype: .mixed,
                    parts: [
                        .init(headers: .init(contentType: .textPlainUTF8, contentTransferEncoding: encoding), content: .init("Caf\u{E9} = open")),
                        .init(headers: note, content: .init("Attached = here")),
                    ],
                    boundary: IETF.RFC.`2046`.Boundary("outer")
                )
                let seen = Seen()

                try await Self.sender(200, into: seen).send(Self.letter(.multipart(multipart)))

                let body = Self.body(try #require(seen.requests.withLock { $0.first }))
                #expect(body.contains("\r\n\r\nCaf\u{E9} = open\r\n"))
                #expect(body.contains("\r\n\r\nAttached = here\r\n"))
            }
        }

        @Test
        func `a body of another charset is unsupported and names its field`() async throws {
            let letter = try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                date: Self.date,
                subject: "Latin",
                body: .text([Byte(bitPattern: 0x48)], charset: .iso88591)
            )

            #expect(try await Self.failure(letter, answering: 200) == .unsupported(.text))
        }

        static func mixed(_ parts: [IETF.RFC.`2046`.BodyPart]) throws -> Email {
            try letter(.multipart(try .init(subtype: .mixed, parts: parts, boundary: IETF.RFC.`2046`.Boundary("mixed-boundary"))))
        }

        static let plain = IETF.RFC.`2046`.BodyPart(headers: .init(contentType: .textPlainUTF8), content: .init("Hello."))

        static func inline(
            contentID: String,
            filename: String?,
            type: IETF.RFC.`2183`.DispositionType = .inline
        ) throws -> IETF.RFC.`2046`.BodyPart {
            var headers = IETF.RFC.`2046`.BodyPart.Headers(contentType: try IETF.RFC.`2045`.ContentType("image/png"))
            headers.contentDisposition = .init(type: type, parameters: .init(filename: try filename.map { try IETF.RFC.`2183`.Filename($0) }))
            headers.custom = [.contentId: try IETF.RFC.`5322`.Header.Value(contentID)]
            return .init(headers: headers, content: .init("PICTURE"))
        }

        @Test(arguments: [("plain", Mail.Undelivered.Field.text), ("html", .html)])
        func `a second text or HTML part is unsupported and names its field`(subtype: String, field: Mail.Undelivered.Field) async throws {
            let type = try IETF.RFC.`2045`.ContentType("text/\(subtype); charset=UTF-8")
            let letter = try Self.mixed([
                .init(headers: .init(contentType: type), content: .init("FIRSTPART")),
                .init(headers: .init(contentType: type), content: .init("SECONDPART")),
            ])

            #expect(try await Self.failure(letter, answering: 200) == .unsupported(field))
        }

        @Test(arguments: ["X-Note", "x-note"])
        func `two headers of one name are unsupported`(second: String) async throws {
            let letter = try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                date: Self.date,
                subject: "Headers",
                body: .text("Hello.".utf8.map(Byte.init(bitPattern:))),
                additionalHeaders: [
                    try IETF.RFC.`5322`.Header.Name("X-Note"): try IETF.RFC.`5322`.Header.Value("first"),
                    try IETF.RFC.`5322`.Header.Name(second): try IETF.RFC.`5322`.Header.Value("second"),
                ]
            )

            #expect(try await Self.failure(letter, answering: 200) == .unsupported(.headers))
        }

        @Test(arguments: ["logo.png", nil])
        func `an inline part with a Content-ID is posted inline under that name`(filename: String?) async throws {
            let seen = Seen()

            try await Self.sender(200, into: seen).send(Self.mixed([Self.plain, Self.inline(contentID: "<logo.png>", filename: filename)]))

            let body = Self.body(try #require(seen.requests.withLock { $0.first }))
            #expect(body.contains("filename=\"logo.png\"; name=\"inline\""))
            #expect(body.contains("\r\n\r\nPICTURE\r\n"))
        }

        @Test
        func `a Content-ID Mailgun cannot give a file is unsupported`() async throws {
            let renamed = try Self.mixed([Self.plain, Self.inline(contentID: "<logo@example.com>", filename: "logo.png")])
            let attached = try Self.mixed([Self.plain, Self.inline(contentID: "<logo.png>", filename: "logo.png", type: .attachment)])

            #expect(try await Self.failure(renamed, answering: 200) == .unsupported(.attachments))
            #expect(try await Self.failure(attached, answering: 200) == .unsupported(.attachments))
        }

        @Test
        func `a header of a part that Mailgun cannot carry is unsupported and names its field`() async throws {
            var headers = IETF.RFC.`2046`.BodyPart.Headers(contentType: .textPlainUTF8)
            headers.custom = [.contentId: try IETF.RFC.`5322`.Header.Value("<body>")]
            let letter = try Self.mixed([.init(headers: headers, content: .init("Hello."))])

            #expect(try await Self.failure(letter, answering: 200) == .unsupported(.text))
        }

        @Test
        func `a client error is refused and a server error is unavailable`() async throws {
            let letter = try Self.letter()
            #expect(try await Self.failure(letter, answering: 401) == .refused(reason: "Queued. Thank you."))
            #expect(try await Self.failure(letter, answering: 503) == .unavailable)
            #expect(try await Self.failure(letter, answering: 429) == .unavailable)
        }

        @Test
        func `a batch sends one request for each letter and answers one result for each`() async throws {
            let seen = Seen()
            let bad = try Email(
                to: [Email.Address("person@example.com")],
                from: Email.Address("support@example.com"),
                date: Self.date,
                subject: "Latin",
                body: .text([Byte(bitPattern: 0x48)], charset: .iso88591)
            )

            let sender = try Self.sender(200, into: seen)
            let results = await sender.send([try Self.letter(subject: "One"), bad, try Self.letter(subject: "Two")])

            #expect(seen.requests.withLock { $0.count } == 2)
            #expect(results.count == 3)
            #expect(results[0].isSuccess)
            #expect(results[1].failure == .unsupported(.text))
            #expect(results[2].isSuccess)
        }
    }

    extension Result {
        fileprivate var isSuccess: Bool { if case .success = self { true } else { false } }
        fileprivate var failure: Failure? { if case .failure(let error) = self { error } else { nil } }
    }
#endif
