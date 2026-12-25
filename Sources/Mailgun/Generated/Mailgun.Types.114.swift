public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAccountsApiSubaccountResponse: Hashable, Sendable, JSON.Coded {
        public var subaccount: Mailgun.GithubComMailgunAccountsApiSubaccount?

        public init(subaccount: Mailgun.GithubComMailgunAccountsApiSubaccount? = nil) {
            self.subaccount = subaccount
        }
    }
}
