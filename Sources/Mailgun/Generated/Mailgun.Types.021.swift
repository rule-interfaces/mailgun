public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountDomainsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunTowerApiAccountItem]
        public var totalCount: Int64

        public init(items: [Mailgun.GithubComMailgunTowerApiAccountItem], totalCount: Int64) {
            self.items = items
            self.totalCount = totalCount
        }
    }
}
