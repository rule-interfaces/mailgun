import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Forwarded: JSON.Coded, Hashable, Sendable {
        public var recipient: Email.Address
        public var sender: Email.Address
        public var subject: String?
        public var signature: Mailgun.Signature

        public init(recipient: Email.Address, sender: Email.Address, subject: String? = nil, signature: Mailgun.Signature) {
            self.recipient = recipient
            self.sender = sender
            self.subject = subject
            self.signature = signature
        }
    }
}
