import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Authority.Selector {
    public struct Activate: Sendable {
        package let contract: MailgunContracts.API
        package let authorityName: String
        package let selector: String
    }
}

extension Mailgun.Path.V4.Authority.Selector {
    public var activate: Mailgun.Path.V4.Authority.Selector.Activate { .init(contract: contract, authorityName: authorityName, selector: selector) }
}

extension Mailgun.Path.V4.Authority.Selector.Activate {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainKeyResp {
        try await self.contract.v4.domains.keys.activate.replace(authorityName: self.authorityName, selector: self.selector)
    }
}
