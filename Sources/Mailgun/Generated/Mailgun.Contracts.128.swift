import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Domains.Item {
    public struct Verify: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V4.Domains.Item {
    public var verify: Mailgun.Path.V4.Domains.Item.Verify { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V4.Domains.Item.Verify {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiVerifyDomainResponse { try await self.contract.v4.domains.verify.replace(name: self.name) }
}
