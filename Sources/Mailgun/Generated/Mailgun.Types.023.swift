public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountListIpsDetailedIPsResponseDoc: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunTowerApiAccountListIpsAccountIPDoc]
        public var totalCount: Int64

        public init(items: [Mailgun.GithubComMailgunTowerApiAccountListIpsAccountIPDoc], totalCount: Int64) {
            self.items = items
            self.totalCount = totalCount
        }
    }
}
