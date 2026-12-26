import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct IpPools: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var ipPools: Mailgun.Path.V3.IpPools { .init(contract: contract) }
}

extension Mailgun.Path.V3.IpPools {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiIpPoolsListSuccessResponse { try await self.contract.v3.ipPools.get() }

    public func create(description: String, name: String, ip: String? = nil) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.ipPools.create(MailgunContracts1.V3.IpPools.Request.Create(description: description, name: name, ip: ip))
    }
}
