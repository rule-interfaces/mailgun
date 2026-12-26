public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusKeysKeysResp: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int32
        public var items: [Mailgun.GithubComMailgunCerberusKeysKeyInfoResp]

        public init(totalCount: Int32, items: [Mailgun.GithubComMailgunCerberusKeysKeyInfoResp]) {
            self.totalCount = totalCount
            self.items = items
        }
    }
}
