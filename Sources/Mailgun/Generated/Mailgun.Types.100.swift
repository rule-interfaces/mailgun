public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsApiHitListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunThresholdsApiHitListItem]
        public var total: Int64

        public init(items: [Mailgun.GithubComMailgunThresholdsApiHitListItem], total: Int64) {
            self.items = items
            self.total = total
        }
    }
}
