public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiDomainDippSpilloverDIPPSpilloverResponseDoc: Hashable, Sendable, JSON.Coded {
        public var extraDedicatedIps: Mailgun.GithubComMailgunTowerApiDomainDippSpilloverDIPPSpilloverResponseDoc.ExtraDedicatedIps

        public init(extraDedicatedIps: Mailgun.GithubComMailgunTowerApiDomainDippSpilloverDIPPSpilloverResponseDoc.ExtraDedicatedIps) {
            self.extraDedicatedIps = extraDedicatedIps
        }
    }
}

extension Mailgun.GithubComMailgunTowerApiDomainDippSpilloverDIPPSpilloverResponseDoc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtraDedicatedIps: Hashable, Sendable, JSON.Coded {
        public var poolId: String

        public init(poolId: String) {
            self.poolId = poolId
        }
    }
}
