import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Mailgun {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Forwarded: JSON.Coded, Hashable, Sendable {
        public var recipient: Email.Address
        public var sender: Email.Address
        public var from: Email.Address?
        public var subject: String?
        public var text: String?
        public var html: String?
        public var stripped: Mailgun.Forwarded.Stripped = .init()
        public var signature: Mailgun.Signature
    }
}
