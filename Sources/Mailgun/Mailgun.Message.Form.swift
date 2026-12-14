public import Byte
public import Coder
public import HTTP
public import HTTP_Router

extension Mailgun.Message {
    @frozen public struct Form: Sendable {
        public init() {}
    }
}

extension Mailgun.Message.Form: HTTP.Body.Coder.`Protocol` {
    public typealias Input = [Byte]
    public typealias Output = Mailgun.Message
    public typealias Buffer = [Byte]
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public static var contentType: HTTP.MediaType { Mailgun.Form.contentType }

    public func parse(_ input: inout [Byte]) throws(HTTP.Router.Error) -> Mailgun.Message {
        var from: Email.Address?
        var subject: String?
        var to: [Email.Address] = []
        var cc: [Email.Address] = []
        var bcc: [Email.Address] = []
        var tags: [Mailgun.Tag] = []
        var headers: [Mailgun.Message.Header] = []
        var text: String?
        var html: String?
        var tracking: Bool?
        var clicks: Mailgun.Message.Clicks?
        var opens: Bool?
        var testing: Bool?
        for (name, value) in Mailgun.Form.pairs(input) {
            switch name {
            case "from": try Mailgun.Form.once(try Mailgun.Form.address(value), into: &from)
            case "to": to.append(try Mailgun.Form.address(value))
            case "cc": cc.append(try Mailgun.Form.address(value))
            case "bcc": bcc.append(try Mailgun.Form.address(value))
            case "subject": try Mailgun.Form.once(value, into: &subject)
            case "text": try Mailgun.Form.once(value, into: &text)
            case "html": try Mailgun.Form.once(value, into: &html)
            case "o:tag": tags.append(Mailgun.Tag(rawValue: value))
            case "o:tracking": try Mailgun.Form.once(try Mailgun.Form.flag(value), into: &tracking)
            case "o:tracking-opens": try Mailgun.Form.once(try Mailgun.Form.flag(value), into: &opens)
            case "o:testmode": try Mailgun.Form.once(try Mailgun.Form.flag(value), into: &testing)

            case "o:tracking-clicks":
                guard let value = Mailgun.Message.Clicks(rawValue: value) else { throw .malformed }
                try Mailgun.Form.once(value, into: &clicks)

            default:
                guard name.hasPrefix("h:"), name.count > 2 else { throw .malformed }
                headers.append(Mailgun.Message.Header(name: String(name.dropFirst(2)), value: value))
            }
        }
        guard let from, let subject, !to.isEmpty else { throw .malformed }
        input = []
        return Mailgun.Message(
            from: from,
            to: to,
            cc: cc,
            bcc: bcc,
            subject: subject,
            text: text,
            html: html,
            tags: tags,
            tracking: tracking,
            clicks: clicks,
            opens: opens,
            testing: testing,
            headers: headers
        )
    }

    public func serialize(_ output: Mailgun.Message, into buffer: inout [Byte]) throws(HTTP.Router.Error) {
        var pairs: [(String, String)] = [("from", output.from.description)]
        pairs += output.to.map { ("to", $0.description) }
        pairs += output.cc.map { ("cc", $0.description) }
        pairs += output.bcc.map { ("bcc", $0.description) }
        pairs.append(("subject", output.subject))
        if let text = output.text { pairs.append(("text", text)) }
        if let html = output.html { pairs.append(("html", html)) }
        pairs += output.tags.map { ("o:tag", $0.description) }
        if let tracking = output.tracking { pairs.append(("o:tracking", Mailgun.Form.flag(tracking))) }
        if let clicks = output.clicks { pairs.append(("o:tracking-clicks", clicks.description)) }
        if let opens = output.opens { pairs.append(("o:tracking-opens", Mailgun.Form.flag(opens))) }
        if let testing = output.testing { pairs.append(("o:testmode", Mailgun.Form.flag(testing))) }
        pairs += output.headers.map { ("h:" + $0.name, $0.value) }
        buffer.append(contentsOf: Mailgun.Form.bytes(pairs))
    }
}
