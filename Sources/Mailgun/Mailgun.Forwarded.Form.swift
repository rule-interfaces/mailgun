public import Byte
public import Coder
public import HTTP
public import HTTP_Router

extension Mailgun.Forwarded {
    @frozen public struct Form: Sendable {
        public init() {}
    }
}

extension Mailgun.Forwarded.Form: HTTP.Body.Coder.`Protocol` {
    public typealias Input = [Byte]
    public typealias Output = Mailgun.Forwarded
    public typealias Buffer = [Byte]
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public static var contentType: HTTP.MediaType { Mailgun.Form.contentType }

    public func parse(_ input: inout [Byte]) throws(HTTP.Router.Error) -> Mailgun.Forwarded {
        var recipient: Email.Address?
        var sender: Email.Address?
        var subject: String?
        var timestamp: String?
        var token: String?
        var signature: String?
        for (name, value) in Mailgun.Form.pairs(input) {
            switch name {
            case "recipient": try Mailgun.Form.once(try Mailgun.Form.address(value), into: &recipient)
            case "sender": try Mailgun.Form.once(try Mailgun.Form.address(value), into: &sender)
            case "subject": try Mailgun.Form.once(value, into: &subject)
            case "timestamp": try Mailgun.Form.once(value, into: &timestamp)
            case "token": try Mailgun.Form.once(value, into: &token)
            case "signature": try Mailgun.Form.once(value, into: &signature)
            default: continue
            }
        }
        guard let recipient, let sender, let timestamp, let token, let signature else { throw .malformed }
        input = []
        return Mailgun.Forwarded(
            recipient: recipient,
            sender: sender,
            subject: subject,
            signature: Mailgun.Signature(timestamp: timestamp, token: token, signature: signature)
        )
    }

    public func serialize(_ output: Mailgun.Forwarded, into buffer: inout [Byte]) throws(HTTP.Router.Error) {
        var pairs: [(String, String)] = [("recipient", output.recipient.description), ("sender", output.sender.description)]
        if let subject = output.subject { pairs.append(("subject", subject)) }
        pairs += [
            ("timestamp", output.signature.timestamp),
            ("token", output.signature.token),
            ("signature", output.signature.signature),
        ]
        buffer.append(contentsOf: Mailgun.Form.bytes(pairs))
    }
}
