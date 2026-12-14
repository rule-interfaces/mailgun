import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Forwarded: JSON.Coded, Hashable, Sendable {
        public var recipient: Email.Address
        public var sender: Email.Address
        public var from: Email.Address?
        public var subject: String?
        public var text: String?
        public var html: String?
        public var stripped: Mailgun.Forwarded.Stripped
        public var signature: Mailgun.Signature

        public init(
            recipient: Email.Address,
            sender: Email.Address,
            from: Email.Address? = nil,
            subject: String? = nil,
            text: String? = nil,
            html: String? = nil,
            stripped: Mailgun.Forwarded.Stripped = .init(),
            signature: Mailgun.Signature
        ) {
            self.recipient = recipient
            self.sender = sender
            self.from = from
            self.subject = subject
            self.text = text
            self.html = html
            self.stripped = stripped
            self.signature = signature
        }
    }
}
