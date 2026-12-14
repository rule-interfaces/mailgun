#if Email
    import Byte
    public import Email
    import IETF_RFC_2046
    import IETF_RFC_5322
    public import Mailgun

    extension Mailgun.Message {
        public init(_ letter: Email) throws(Email.Undelivered) {
            var text: String?
            var html: String?
            switch letter.body {
            case .text(let bytes, _):
                text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)

            case .html(let bytes, _):
                html = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)

            case .multipart(let multipart):
                guard multipart.subtype == .alternative else {
                    throw Email.Undelivered("Mailgun takes a text and an HTML body as alternatives, not a multipart/\(multipart.subtype.rawValue) one")
                }
                for part in multipart.parts {
                    let content = String(decoding: part.content.rawValue.map(\.bitPattern), as: UTF8.self)
                    switch (part.contentType?.type.lowercased(), part.contentType?.subtype.lowercased()) {
                    case ("text", "plain"): text = content
                    case ("text", "html"): html = content
                    default: throw Email.Undelivered("Mailgun takes a text and an HTML part, not another kind of part")
                    }
                }
            }
            var headers = letter.additionalHeaders.map { header in
                Mailgun.Message.Header(name: header.name.rawValue, value: header.value.rawValue)
            }
            if let replyTo = letter.replyTo {
                headers.insert(Mailgun.Message.Header(name: "Reply-To", value: replyTo.description), at: 0)
            }
            self.init(
                from: letter.from,
                to: letter.to,
                cc: letter.cc ?? [],
                bcc: letter.bcc ?? [],
                subject: letter.subject,
                text: text,
                html: html,
                headers: headers
            )
        }
    }
#endif
