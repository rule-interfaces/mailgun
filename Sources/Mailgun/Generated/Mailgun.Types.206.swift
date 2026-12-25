import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelMessage: Hashable, Sendable, JSON.Coded {
        public var headers: Mailgun.GithubComMailgunLogsApiPkgApiModelMessageHeaders?
        public var attachments: [Mailgun.GithubComMailgunLogsApiPkgApiModelAttachment]?
        public var recipients: [String]?
        public var size: Int64?
        @Named("scheduled-for")
        public var scheduledFor: Int64?

        public init(
            headers: Mailgun.GithubComMailgunLogsApiPkgApiModelMessageHeaders? = nil,
            attachments: [Mailgun.GithubComMailgunLogsApiPkgApiModelAttachment]? = nil,
            recipients: [String]? = nil,
            size: Int64? = nil,
            scheduledFor: Int64? = nil
        ) {
            self.headers = headers
            self.attachments = attachments
            self.recipients = recipients
            self.size = size
            self.scheduledFor = scheduledFor
        }
    }
}
