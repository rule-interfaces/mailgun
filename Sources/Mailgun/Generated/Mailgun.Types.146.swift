public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunPathfinderHttpapiForward: Hashable, Sendable, JSON.Coded {
        public var urls: [String]
        public var recipients: [String]?
        public var store: String?

        public init(urls: [String], recipients: [String]? = nil, store: String? = nil) {
            self.urls = urls
            self.recipients = recipients
            self.store = store
        }
    }
}
