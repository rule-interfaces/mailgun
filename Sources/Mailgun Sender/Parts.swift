#if Mail
    import Byte
    import HTTP
    import HTTP_Router_Multipart
    public import Mail
    public import Mailgun
    import IETF_RFC_2045
    import IETF_RFC_2046
    import IETF_RFC_2183
    import IETF_RFC_5322
    import IETF_RFC_6838

    extension Mailgun.API.V3.Request.Messages {
        public init(_ letter: Email) throws(Mail.Undelivered) {
            var parts = Parts()
            try parts.read(letter.body)
            guard parts.text != nil || parts.html != nil else { throw .unsupported(.text) }
            var headers: [String: String] = [:]
            var names: Set<IETF.RFC.`5322`.Header.Name> = []
            for header in letter.additionalHeaders {
                guard names.insert(header.name).inserted else { throw .unsupported(.headers) }
                headers[header.name.description] = header.value.description
            }
            if let replyTo = letter.replyTo {
                headers["Reply-To"] = replyTo.description
            }
            headers["Date"] = letter.date.description
            self.init(
                from: letter.from.description,
                to: letter.to.map(\.description),
                subject: letter.subject,
                attachment: parts.attachments,
                inline: parts.inlines,
                cc: letter.cc?.map(\.description),
                bcc: letter.bcc?.map(\.description),
                text: parts.text,
                html: parts.html,
                headers: headers
            )
        }
    }

    private struct Parts {
        var text: String?
        var html: String?
        var attachments: [HTTP.Body.Multipart.File] = []
        var inlines: [HTTP.Body.Multipart.File] = []
    }

    extension Parts {

        mutating func read(_ body: Email.Body) throws(Mail.Undelivered) {
            switch body {
            case .text(let bytes, let charset):
                guard charset == .utf8 || charset == .usASCII else { throw .unsupported(.text) }
                try add(text: String(decoding: bytes.map(\.bitPattern), as: UTF8.self))

            case .html(let bytes, let charset):
                guard charset == .utf8 || charset == .usASCII else { throw .unsupported(.html) }
                try add(html: String(decoding: bytes.map(\.bitPattern), as: UTF8.self))

            case .multipart(let multipart):
                try read(multipart)
            }
        }

        mutating func add(text: String) throws(Mail.Undelivered) {
            guard self.text == nil else { throw .unsupported(.text) }
            self.text = text
        }

        mutating func add(html: String) throws(Mail.Undelivered) {
            guard self.html == nil else { throw .unsupported(.html) }
            self.html = html
        }

        mutating func read(_ multipart: IETF.RFC.`2046`.Multipart) throws(Mail.Undelivered) {
            for part in multipart.parts {
                try read(part)
            }
        }

        mutating func read(_ part: IETF.RFC.`2046`.BodyPart) throws(Mail.Undelivered) {
            let disposition = part.headers.contentDisposition
            let type = part.contentType
            var filename = disposition?.filename
            var identifier: String?
            for header in part.headers.custom {
                guard header.name == .contentId, identifier == nil else { throw .unsupported(field(of: part)) }
                identifier = String(header.value.description.drop { $0 == "<" }.prefix { $0 != ">" })
            }
            if let identifier {
                let field = field(of: part)
                guard field == .attachments, disposition?.type == .inline, (filename?.value ?? identifier) == identifier else {
                    throw .unsupported(field)
                }
                do throws(IETF.RFC.`2183`.Filename.Error) {
                    filename = try IETF.RFC.`2183`.Filename(identifier)
                } catch {
                    throw .unsupported(.attachments)
                }
            }
            if let filename {
                var contentType: HTTP.MediaType?
                if let type {
                    do throws(IETF.RFC.`6838`.MediaType.Error) {
                        contentType = try IETF.RFC.`6838`.MediaType(type.description)
                    } catch {
                        throw .unsupported(.attachments)
                    }
                }
                let file = HTTP.Body.Multipart.File(name: filename.value, type: contentType, content: [Byte](part.content))
                if disposition?.type == .inline {
                    inlines.append(file)
                } else {
                    attachments.append(file)
                }
                return
            }
            guard let type else { throw .unsupported(.attachments) }
            switch (type.type.description.lowercased(), type.subtype.description.lowercased()) {
            case ("text", "plain"): try add(text: string(of: part, .text))
            case ("text", "html"): try add(html: string(of: part, .html))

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

        func field(of part: IETF.RFC.`2046`.BodyPart) -> Mail.Undelivered.Field {
            guard part.headers.contentDisposition?.filename == nil, let type = part.contentType else { return .attachments }
            switch (type.type.description.lowercased(), type.subtype.description.lowercased()) {
            case ("text", "plain"): return .text
            case ("text", "html"): return .html
            default: return .attachments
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

        func string(of part: IETF.RFC.`2046`.BodyPart, _ field: Mail.Undelivered.Field) throws(Mail.Undelivered) -> String {
            let charset = part.contentType?.charset ?? .usASCII
            guard charset == .utf8 || charset == .usASCII else { throw .unsupported(field) }
            return String(decoding: [Byte](part.content).map(\.bitPattern), as: UTF8.self)
        }
    }
#endif
