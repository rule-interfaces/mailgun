#if Mail
    import Byte
    public import Mail
    public import Mailgun
    import IETF_RFC_2045
    import IETF_RFC_2046
    import IETF_RFC_2183
    import IETF_RFC_4648
    import IETF_RFC_5322
    import IETF_RFC_6838

    extension Mailgun.Message {
        public init(_ letter: Email) throws(Mail.Undelivered) {
            var parts = Parts()
            try parts.read(letter.body)
            guard parts.text != nil || parts.html != nil else { throw .unsupported(.text) }
            var headers: [String: String] = [:]
            for header in letter.additionalHeaders {
                headers[header.name.description] = header.value.description
            }
            if let replyTo = letter.replyTo {
                headers["Reply-To"] = replyTo.description
            }
            headers["Date"] = letter.date.description
            self.init(
                from: letter.from,
                to: letter.to,
                cc: letter.cc ?? [],
                bcc: letter.bcc ?? [],
                subject: letter.subject,
                text: parts.text,
                html: parts.html,
                headers: headers,
                attachments: parts.attachments
            )
        }
    }

    private struct Parts {
        var text: String?
        var html: String?
        var attachments: [Mailgun.Attachment] = []
    }

    extension Parts {

        mutating func read(_ body: Email.Body) throws(Mail.Undelivered) {
            switch body {
            case .text(let bytes, let charset):
                guard charset == .utf8 || charset == .usASCII else { throw .unsupported(.text) }
                text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)

            case .html(let bytes, let charset):
                guard charset == .utf8 || charset == .usASCII else { throw .unsupported(.html) }
                html = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)

            case .multipart(let multipart):
                try read(multipart)
            }
        }

        mutating func read(_ multipart: IETF.RFC.`2046`.Multipart) throws(Mail.Undelivered) {
            for part in multipart.parts {
                try read(part)
            }
        }

        mutating func read(_ part: IETF.RFC.`2046`.BodyPart) throws(Mail.Undelivered) {
            let disposition = part.headers.contentDisposition
            let type = part.contentType
            if let filename = disposition?.filename {
                var contentType: IETF.RFC.`6838`.MediaType?
                if let type {
                    do throws(IETF.RFC.`6838`.MediaType.Error) {
                        contentType = try IETF.RFC.`6838`.MediaType(type.description)
                    } catch {
                        throw .unsupported(.attachments)
                    }
                }
                attachments.append(
                    Mailgun.Attachment(
                        filename: filename,
                        contentType: contentType,
                        bytes: try content(of: part),
                        inline: disposition?.type == .inline
                    )
                )
                return
            }
            guard let type else { throw .unsupported(.attachments) }
            switch (type.type.description.lowercased(), type.subtype.description.lowercased()) {
            case ("text", "plain"): text = try string(of: part, .text)
            case ("text", "html"): html = try string(of: part, .html)

            case ("multipart", _):
                let nested: IETF.RFC.`2046`.Multipart
                do {
                    nested = try IETF.RFC.`2046`.Multipart(binary: [Byte](part.content), boundary: boundary(of: type), subtype: .mixed)
                } catch {
                    throw .unsupported(.attachments)
                }
                try read(nested)

            default: throw .unsupported(.attachments)
            }
        }

        func boundary(of type: IETF.RFC.`2045`.ContentType) throws(Mail.Undelivered) -> IETF.RFC.`2046`.Boundary {
            guard let text = type.boundary else { throw .unsupported(.attachments) }
            do {
                return try IETF.RFC.`2046`.Boundary(text)
            } catch {
                throw .unsupported(.attachments)
            }
        }

        func content(of part: IETF.RFC.`2046`.BodyPart) throws(Mail.Undelivered) -> [UInt8] {
            switch part.transferEncoding {
            case nil, .sevenBit?, .eightBit?, .binary?:
                return [Byte](part.content).map(\.bitPattern)

            case .base64?:
                guard let bytes = [Byte](base64Encoded: part.content.description) else { throw .unsupported(.attachments) }
                return bytes.map(\.bitPattern)

            case .quotedPrintable?:
                throw .unsupported(.attachments)
            }
        }

        func string(of part: IETF.RFC.`2046`.BodyPart, _ field: Mail.Undelivered.Field) throws(Mail.Undelivered) -> String {
            let charset = part.contentType?.charset ?? .usASCII
            guard charset == .utf8 || charset == .usASCII else { throw .unsupported(field) }
            return String(decoding: try content(of: part), as: UTF8.self)
        }
    }
#endif
