public import Form

extension Mailgun.Forwarded: Form.Coded {
    public static var fields: Fields { Fields() }
}

extension Mailgun.Forwarded {
    public struct Fields {
        let record = Form.Record(
            Form.Member("recipient", Email.Address.fields),
            Form.Member("sender", Email.Address.fields),
            Form.Member("from", Form.Optional(Email.Address.fields)),
            Form.Member("subject", Form.Optional(String.fields)),
            Form.Member("body-plain", Form.Optional(String.fields)),
            Form.Member("stripped-text", Form.Optional(String.fields)),
            Form.Member("body-html", Form.Optional(String.fields)),
            Form.Member("stripped-html", Form.Optional(String.fields)),
            Form.Member("timestamp", String.fields),
            Form.Member("token", String.fields),
            Form.Member("signature", String.fields)
        )

        public init() {}
    }
}

extension Mailgun.Forwarded.Fields: Form.Coding {
    public typealias Input = Form.Node
    public typealias Output = Mailgun.Forwarded
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Mailgun.Forwarded {
        let output = try record.parse(&input)
        return Mailgun.Forwarded(
            recipient: output.0,
            sender: output.1,
            from: output.2,
            subject: output.3,
            text: output.4,
            html: output.6,
            stripped: Mailgun.Forwarded.Stripped(text: output.5, html: output.7),
            signature: Mailgun.Signature(timestamp: Mailgun.Signature.Timestamp(rawValue: output.8), token: output.9, signature: output.10)
        )
    }

    public func serialize(_ output: borrowing Mailgun.Forwarded, into buffer: inout Form.Node) throws(Form.Error) {
        let message = copy output
        try record.serialize(
            (
                message.recipient, message.sender, message.from, message.subject, message.text, message.stripped.text,
                message.html, message.stripped.html, message.signature.timestamp.description, message.signature.token, message.signature.signature
            ),
            into: &buffer
        )
    }
}
