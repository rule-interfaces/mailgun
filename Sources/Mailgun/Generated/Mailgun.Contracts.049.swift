import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips.Item {
    public struct Domains: Sendable {
        package let contract: MailgunContracts.API
        package let ip: String
    }
}

extension Mailgun.Path.V3.Ips.Item {
    public var domains: Mailgun.Path.V3.Ips.Item.Domains { .init(contract: contract, ip: ip) }
}

extension Mailgun.Path.V3.Ips.Item.Domains {
    public func list(limit: Int64, search: String, skip: Int64) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountDomainsResponse {
        try await self.contract.v3.ips.domains.list(ip: self.ip, MailgunContracts1.V3.Ips.Domains.Request.ListQuery(limit: limit, search: search, skip: skip))
    }

    public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse { try await self.contract.v3.ips.domains.create(ip: self.ip) }

    public func delete(alternative: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse {
        try await self.contract.v3.ips.domains.delete(ip: self.ip, MailgunContracts1.V3.Ips.Domains.Request.DeleteQuery(alternative: alternative))
    }
}
