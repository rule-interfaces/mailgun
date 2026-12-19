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
        public var testing: Mailgun.Setting?
        public var tracking: Mailgun.Setting?
        public var clicks: Mailgun.Message.Clicks?
        public var opens: Mailgun.Setting?
        public var tls: Mailgun.Setting?
        @Absent([:])
        public var headers: [String: String]
        @Absent([:])
        public var variables: [String: String]
        @Absent([])
        public var attachments: [Mailgun.Attachment]

        public init(
            from: Email.Address,
            to: [Email.Address],
            cc: [Email.Address] = [],
            bcc: [Email.Address] = [],
            subject: String,
            text: String? = nil,
            html: String? = nil,
            tags: [Mailgun.Tag] = [],
            testing: Mailgun.Setting? = nil,
            tracking: Mailgun.Setting? = nil,
            clicks: Mailgun.Message.Clicks? = nil,
            opens: Mailgun.Setting? = nil,
            tls: Mailgun.Setting? = nil,
            headers: [String: String] = [:],
            variables: [String: String] = [:],
            attachments: [Mailgun.Attachment] = []
        ) {
            self.from = from
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.subject = subject
            self.text = text
            self.html = html
            self.tags = tags
            self.testing = testing
            self.tracking = tracking
            self.clicks = clicks
            self.opens = opens
            self.tls = tls
            self.headers = headers
            self.variables = variables
            self.attachments = attachments
        }
    }
}
