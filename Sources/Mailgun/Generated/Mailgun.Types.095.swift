public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsApiSendAlertListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunThresholdsApiSendAlertItem]
        public var total: Int64

        public init(items: [Mailgun.GithubComMailgunThresholdsApiSendAlertItem], total: Int64) {
            self.items = items
            self.total = total
        }
    }
}
