public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiAccountLevelWebhookView: Hashable, Sendable, JSON.Coded {
        public var webhookId: String
        public var description: String
        public var url: String
        public var eventTypes: [String]
        public var createdAt: String
        public var excludeSubaccounts: Bool?

        public init(webhookId: String, description: String, url: String, eventTypes: [String], createdAt: String, excludeSubaccounts: Bool? = nil) {
            self.webhookId = webhookId
            self.description = description
            self.url = url
            self.eventTypes = eventTypes
            self.createdAt = createdAt
            self.excludeSubaccounts = excludeSubaccounts
        }
    }
}
