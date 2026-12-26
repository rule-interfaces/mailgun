import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking {
    public struct Open: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking {
    public var open: Mailgun.Path.V3.Domains.ItemStep2.Tracking.Open { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking.Open {
    public func replace(active: Bool? = nil, placeAtTheTop: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp {
        try await self.contract.v3.domains.tracking.open.replace(name: self.name, MailgunContracts1.V3.Domains.Tracking.Open.Request.Replace(active: active, placeAtTheTop: placeAtTheTop))
    }
}
