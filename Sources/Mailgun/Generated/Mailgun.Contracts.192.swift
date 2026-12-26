import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Email {
    public struct Test: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Email {
    public var test: Mailgun.Path.V1.Alerts.Email.Test { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Email.Test {
    public func create(eventType: String, emails: [String]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.alerts.email.test.create(MailgunContracts2.V1.Alerts.Email.Test.Request.Create(eventType: eventType, emails: emails))
    }
}
