import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V2 {
    public struct IpWhitelist: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V2 {
    public var ipWhitelist: Mailgun.Path.V2.IpWhitelist { .init(contract: contract) }
}

extension Mailgun.Path.V2.IpWhitelist {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp { try await self.contract.v2.ipWhitelist.get() }

    public func create(address: String, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp {
        try await self.contract.v2.ipWhitelist.create(MailgunContracts2.V2.IpWhitelist.Request.Create(address: address, description: description))
    }

    public func replace(address: String, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp {
        try await self.contract.v2.ipWhitelist.replace(MailgunContracts2.V2.IpWhitelist.Request.Replace(address: address, description: description))
    }

    public func delete(address: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp {
        try await self.contract.v2.ipWhitelist.delete(MailgunContracts2.V2.IpWhitelist.Request.DeleteQuery(address: address))
    }
}
