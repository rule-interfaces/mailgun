import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageObject: Hashable, Sendable, JSON.Coded {
        public var attachments: [Mailgun.MessageObject.Attachments]
        public var headers: Mailgun.MessageObject.Headers
        public var size: Int64
        @Named("scheduled-for")
        public var scheduledFor: String?

        public init(attachments: [Mailgun.MessageObject.Attachments], headers: Mailgun.MessageObject.Headers, size: Int64, scheduledFor: String? = nil) {
            self.attachments = attachments
            self.headers = headers
            self.size = size
            self.scheduledFor = scheduledFor
        }
    }
}

extension Mailgun.MessageObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var filename: String
        @Named("content-type")
        public var contentType: String
        public var size: Int64

        public init(filename: String, contentType: String, size: Int64) {
            self.filename = filename
            self.contentType = contentType
            self.size = size
        }
    }
}

extension Mailgun.MessageObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        @Named("message-id")
        public var messageId: String
        public var from: String
        public var to: String?
        public var subject: String?

        public init(messageId: String, from: String, to: String? = nil, subject: String? = nil) {
            self.messageId = messageId
            self.from = from
            self.to = to
            self.subject = subject
        }
    }
}
