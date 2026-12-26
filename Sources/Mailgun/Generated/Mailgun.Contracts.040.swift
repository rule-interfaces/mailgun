public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips.Domain {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Ips.Domain {
    public func callAsFunction(_ name: String) -> Mailgun.Path.V3.Ips.Domain.Item { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Ips.Domain.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiDomainDippSpilloverDIPPSpilloverResponseDoc { try await self.contract.v3.ips.domain.get(name: self.name) }

    public func update(extraDedicatedIps: MailgunContracts1.V3.Ips.Domain.Request.Update.ExtraDedicatedIps) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.ips.domain.update(name: self.name, MailgunContracts1.V3.Ips.Domain.Request.Update(extraDedicatedIps: extraDedicatedIps))
    }
}
