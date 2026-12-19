public import Form

extension Mailgun.Message: Form.Coded {
    public static var fields: Fields { Fields() }
}

extension Mailgun.Message {
    public struct Fields {
        let record = Form.Record(
            Form.Member("from", Email.Address.fields),
            Form.Member("to", Form.Repeated(Email.Address.fields)),
            Form.Member("cc", Form.Repeated(Email.Address.fields)),
            Form.Member("bcc", Form.Repeated(Email.Address.fields)),
            Form.Member("subject", String.fields),
            Form.Member("text", Form.Optional(String.fields)),
            Form.Member("html", Form.Optional(String.fields)),
            Form.Member("o:tag", Form.Repeated(Mailgun.Tag.fields)),
            Form.Member("o:testmode", Form.Optional(Mailgun.Setting.fields)),
            Form.Member("o:tracking", Form.Optional(Mailgun.Setting.fields)),
            Form.Member("o:tracking-clicks", Form.Optional(Mailgun.Message.Clicks.fields)),
            Form.Member("o:tracking-opens", Form.Optional(Mailgun.Setting.fields)),
            Form.Member("o:require-tls", Form.Optional(Mailgun.Setting.fields)),
            Form.Member(prefixed: "h:", Form.Dictionary(String.fields), absent: [:]),
            Form.Member(prefixed: "v:", Form.Dictionary(String.fields), absent: [:])
        )

        public init() {}
    }
}

extension Mailgun.Message.Fields: Form.Coding {
    public typealias Input = Form.Node
    public typealias Output = Mailgun.Message
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Mailgun.Message {
        let output = try record.parse(&input)
        return Mailgun.Message(
            from: output.0,
            to: output.1,
            cc: output.2,
            bcc: output.3,
            subject: output.4,
            text: output.5,
            html: output.6,
            tags: output.7,
            testing: output.8,
            tracking: output.9,
            clicks: output.10,
            opens: output.11,
            tls: output.12,
            headers: output.13,
            variables: output.14,
            attachments: []
        )
    }

    public func serialize(_ output: borrowing Mailgun.Message, into buffer: inout Form.Node) throws(Form.Error) {
        let message = copy output
        try record.serialize(
            (
                message.from, message.to, message.cc, message.bcc, message.subject, message.text, message.html, message.tags,
                message.testing, message.tracking, message.clicks, message.opens, message.tls, message.headers, message.variables
            ),
            into: &buffer
        )
    }
}
