public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips.Account {
    public struct Settings: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips.Account {
    public var settings: Mailgun.Path.V3.Ips.Account.Settings { .init(contract: contract) }
}

extension Mailgun.Path.V3.Ips.Account.Settings {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc { try await self.contract.v3.ips.account.settings.get() }

    public func update(extraDedicatedIps: MailgunContracts1.V3.Ips.Account.Settings.Request.Update.ExtraDedicatedIps) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.ips.account.settings.update(MailgunContracts1.V3.Ips.Account.Settings.Request.Update(extraDedicatedIps: extraDedicatedIps))
    }
}
