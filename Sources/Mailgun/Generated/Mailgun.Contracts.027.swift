import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking {
    public struct Click: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking {
    public var click: Mailgun.Path.V3.Domains.ItemStep2.Tracking.Click { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking.Click {
    public func replace(active: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingClickResp {
        try await self.contract.v3.domains.tracking.click.replace(name: self.name, MailgunContracts1.V3.Domains.Tracking.Click.Request.Replace(active: active))
    }
}
