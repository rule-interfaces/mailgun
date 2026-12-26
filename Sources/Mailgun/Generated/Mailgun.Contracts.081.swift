import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Address.Public {
    public struct Threshold: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address.Public {
    public var threshold: Mailgun.Path.V3.Address.Public.Threshold { .init(contract: contract) }
}

extension Mailgun.Path.V3.Address.Public.Threshold {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiGetThresholdResp { try await self.contract.v3.address.`public`.threshold.get() }
}
