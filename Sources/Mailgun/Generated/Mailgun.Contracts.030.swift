import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public struct DkimAuthority: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public var dkimAuthority: Mailgun.Path.V3.Domains.ItemStep2.DkimAuthority { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.DkimAuthority {
    public func replace(self _self: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiReassignDkimAuthorityResp {
        try await self.contract.v3.domains.dkimAuthority.replace(name: self.name, MailgunContracts1.V3.Domains.DkimAuthority.Request.Replace(self: _self))
    }
}
