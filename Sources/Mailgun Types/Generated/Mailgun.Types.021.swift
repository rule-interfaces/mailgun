public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountDomainsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunTowerApiAccountItem]
        public var totalCount: Int32

        public init(items: [Mailgun.GithubComMailgunTowerApiAccountItem], totalCount: Int32) {
            self.items = items
            self.totalCount = totalCount
        }
    }
}
