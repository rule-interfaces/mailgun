import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelMessageHeaders: Hashable, Sendable, JSON.Coded {
        public var to: String?
        @Named("message-id")
        public var messageId: String?
        public var from: String?
        public var subject: String?

        public init(to: String? = nil, messageId: String? = nil, from: String? = nil, subject: String? = nil) {
            self.to = to
            self.messageId = messageId
            self.from = from
            self.subject = subject
        }
    }
}
