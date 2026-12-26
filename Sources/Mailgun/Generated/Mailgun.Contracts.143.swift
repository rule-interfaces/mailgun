import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Authority.Selector {
    public struct Deactivate: Sendable {
        package let contract: MailgunContracts.API
        package let authorityName: String
        package let selector: String
    }
}

extension Mailgun.Path.V4.Authority.Selector {
    public var deactivate: Mailgun.Path.V4.Authority.Selector.Deactivate { .init(contract: contract, authorityName: authorityName, selector: selector) }
}

extension Mailgun.Path.V4.Authority.Selector.Deactivate {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainKeyResp {
        try await self.contract.v4.domains.keys.deactivate.replace(authorityName: self.authorityName, selector: self.selector)
    }
}
