public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiWebhookURLs: Hashable, Sendable, JSON.Coded {
        public var urls: [String]

        public init(urls: [String]) {
            self.urls = urls
        }
    }
}
