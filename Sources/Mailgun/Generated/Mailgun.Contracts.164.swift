import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.DynamicPools.Domains.Item {
    public struct History: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.DynamicPools.Domains.Item {
    public var history: Mailgun.Path.V1.DynamicPools.Domains.Item.History { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V1.DynamicPools.Domains.Item.History {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchModelHistoryRecord { try await self.contract.v1.dynamicPools.domains.history.get(name: self.name) }
}
