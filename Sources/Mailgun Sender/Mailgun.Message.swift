#if Email
    public import Email
    import IETF_RFC_5322
    public import Mailgun

    extension Mailgun.Message {
        public init(_ letter: Email) throws(Email.Undelivered) {
            let text = letter.body.text(of: "plain")
            let html = letter.body.text(of: "html")
            guard text != nil || html != nil else {
                throw Email.Undelivered("Mailgun takes a plain text body, an HTML body or both as alternatives in UTF-8, not this body")
            }
            var headers: [String: String] = [:]
            for header in letter.additionalHeaders {
                headers[header.name.description] = header.value.description
            }
            if let replyTo = letter.replyTo {
                headers["Reply-To"] = replyTo.description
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
