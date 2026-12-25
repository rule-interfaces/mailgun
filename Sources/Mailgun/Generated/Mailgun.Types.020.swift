public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc: Hashable, Sendable, JSON.Coded {
        public var extraDedicatedIps: Mailgun.GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc.ExtraDedicatedIps

        public init(extraDedicatedIps: Mailgun.GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc.ExtraDedicatedIps) {
            self.extraDedicatedIps = extraDedicatedIps
        }
    }
}

extension Mailgun.GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtraDedicatedIps: Hashable, Sendable, JSON.Coded {
        public var poolId: String

        public init(poolId: String) {
            self.poolId = poolId
        }
    }
}
