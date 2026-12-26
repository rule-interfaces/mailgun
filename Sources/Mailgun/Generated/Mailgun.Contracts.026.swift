import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public struct Tracking: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public var tracking: Mailgun.Path.V3.Domains.ItemStep2.Tracking { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainTrackingResp { try await self.contract.v3.domains.tracking.get(name: self.name) }
}
