import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Mailgun {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Message: JSON.Coded, Hashable, Sendable {
        public var from: Email.Address
        public var to: [Email.Address]
        @Absent([])
        public var cc: [Email.Address] = []
        @Absent([])
        public var bcc: [Email.Address] = []
        public var subject: String
        public var text: String?
        public var html: String?
        @Absent([])
        public var tags: [Mailgun.Tag] = []
        public var testing: Mailgun.Setting?
        public var tracking: Mailgun.Setting?
        public var clicks: Mailgun.Message.Clicks?
        public var opens: Mailgun.Setting?
        public var tls: Mailgun.Setting?
        @Absent([:])
        public var headers: [String: String] = [:]
        @Absent([:])
        public var variables: [String: String] = [:]
        @Absent([])
        public var attachments: [Mailgun.Attachment] = []
    }
}
