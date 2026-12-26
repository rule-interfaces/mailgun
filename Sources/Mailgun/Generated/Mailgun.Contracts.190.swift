import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Webhooks {
    public struct Test: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Webhooks {
    public var test: Mailgun.Path.V1.Alerts.Webhooks.Test { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Webhooks.Test {
    public func create(eventType: String, url: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.alerts.webhooks.test.create(MailgunContracts2.V1.Alerts.Webhooks.Test.Request.Create(eventType: eventType, url: url))
    }
}
