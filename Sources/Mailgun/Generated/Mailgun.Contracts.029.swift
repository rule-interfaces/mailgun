import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking {
    public struct Unsubscribe: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking {
    public var unsubscribe: Mailgun.Path.V3.Domains.ItemStep2.Tracking.Unsubscribe { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Tracking.Unsubscribe {
    public func replace(
        active: Bool? = nil,
        htmlFooter: String? = nil,
        textFooter: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingUnsubscribeResp {
        try await self.contract.v3.domains.tracking.unsubscribe.replace(
            name: self.name,
            MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Request.Replace(active: active, htmlFooter: htmlFooter, textFooter: textFooter)
        )
    }
}
