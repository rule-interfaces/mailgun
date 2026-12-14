import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Message: JSON.Coded, Hashable, Sendable {
        public var from: Email.Address
        public var to: [Email.Address]
        @Absent([])
        public var cc: [Email.Address]
        @Absent([])
        public var bcc: [Email.Address]
        public var subject: String
        public var text: String?
        public var html: String?
        @Absent([])
        public var tags: [Mailgun.Tag]
        public var tracking: Bool?
        public var clicks: Mailgun.Message.Clicks?
        public var opens: Bool?
        public var testing: Bool?
        @Absent([])
        public var headers: [Mailgun.Message.Header]

        public init(
            from: Email.Address,
            to: [Email.Address],
            cc: [Email.Address] = [],
            bcc: [Email.Address] = [],
            subject: String,
            text: String? = nil,
            html: String? = nil,
            tags: [Mailgun.Tag] = [],
            tracking: Bool? = nil,
            clicks: Mailgun.Message.Clicks? = nil,
            opens: Bool? = nil,
            testing: Bool? = nil,
            headers: [Mailgun.Message.Header] = []
        ) {
            self.from = from
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.subject = subject
            self.text = text
            self.html = html
            self.tags = tags
            self.tracking = tracking
            self.clicks = clicks
            self.opens = opens
            self.testing = testing
            self.headers = headers
        }
    }
}
