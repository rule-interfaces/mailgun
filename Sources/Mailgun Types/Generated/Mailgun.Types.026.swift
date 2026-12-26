public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiIpPoolsListSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var ipPools: [Mailgun.GithubComMailgunTowerApiIpPoolsListDIPPDetailsResponse]
        public var message: String

        public init(ipPools: [Mailgun.GithubComMailgunTowerApiIpPoolsListDIPPDetailsResponse], message: String) {
            self.ipPools = ipPools
            self.message = message
        }
    }
}
