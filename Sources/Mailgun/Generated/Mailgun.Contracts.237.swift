import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V2.Domain {
    public struct Status: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V2.Domain {
    public var status: Mailgun.Path.V2.Domain.Status { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V2.Domain.Status {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiStatusResponse { try await self.contract.v2.x509.status.get(domain: self.domain) }
}
