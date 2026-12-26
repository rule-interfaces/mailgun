public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAccountsApiSubaccountListResponse: Hashable, Sendable, JSON.Coded {
        public var subaccounts: [Mailgun.GithubComMailgunAccountsApiSubaccount]?
        public var total: Int64?

        public init(subaccounts: [Mailgun.GithubComMailgunAccountsApiSubaccount]? = nil, total: Int64? = nil) {
            self.subaccounts = subaccounts
            self.total = total
        }
    }
}
