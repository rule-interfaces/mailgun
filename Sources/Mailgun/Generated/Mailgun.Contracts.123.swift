import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep.Aggregates {
    public struct Devices: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep.Aggregates {
    public var devices: Mailgun.Path.V3.ItemStep.Aggregates.Devices { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Aggregates.Devices {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiDevicesAggregateResponse { try await self.contract.v3.aggregates.devices.get(domain: self.domain) }
}
