public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponseItem: Hashable, Sendable, JSON.Coded {
        public var poolId: String
        public var subaccountId: String

        public init(poolId: String, subaccountId: String) {
            self.poolId = poolId
            self.subaccountId = subaccountId
        }
    }
}
