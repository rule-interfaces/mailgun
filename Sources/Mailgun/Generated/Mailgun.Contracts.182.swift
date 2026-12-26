import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts {
    public struct Events: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts {
    public var events: Mailgun.Path.V1.Alerts.Events { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Events {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiListAlertsEventsResp { try await self.contract.v1.alerts.events.get() }
}
