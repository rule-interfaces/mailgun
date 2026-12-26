import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let ip: String
    }
}

extension Mailgun.Path.V3.Ips {
    public func callAsFunction(_ ip: String) -> Mailgun.Path.V3.Ips.Item { .init(contract: contract, ip: ip) }
}

extension Mailgun.Path.V3.Ips.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountGetDocResponse { try await self.contract.v3.ips.get(ip: self.ip) }
}
