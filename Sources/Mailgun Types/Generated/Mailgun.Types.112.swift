public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponseItem]
        public var totalCount: Int32

        public init(items: [Mailgun.GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponseItem], totalCount: Int32) {
            self.items = items
            self.totalCount = totalCount
        }
    }
}
