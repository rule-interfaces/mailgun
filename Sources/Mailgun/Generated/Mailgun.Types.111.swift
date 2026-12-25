public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponseItem]
        public var totalCount: Int64

        public init(items: [Mailgun.GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponseItem], totalCount: Int64) {
            self.items = items
            self.totalCount = totalCount
        }
    }
}
