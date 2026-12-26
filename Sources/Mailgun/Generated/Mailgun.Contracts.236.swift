import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V2 {
    public struct Domain: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V2 {
    public func domain(_ domain: String) -> Mailgun.Path.V2.Domain { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V2.Domain {
    public func update() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiGenerateResponse { try await self.contract.v2.x509.update(domain: self.domain) }

    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiGenerateResponse { try await self.contract.v2.x509.replace(domain: self.domain) }
}
