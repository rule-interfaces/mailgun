import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Ips: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var ips: Mailgun.Path.V3.Ips { .init(contract: contract) }
}

extension Mailgun.Path.V3.Ips {
    public func list(dedicated: Bool? = nil, enabled: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountListIpsDocResponse {
        try await self.contract.v3.ips.list(MailgunContracts1.V3.Ips.RequestValues.ListQuery(dedicated: dedicated, enabled: enabled))
    }
}
