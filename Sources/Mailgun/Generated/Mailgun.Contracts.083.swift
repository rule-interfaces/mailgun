import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Address.Platform {
    public struct Threshold: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address.Platform {
    public var threshold: Mailgun.Path.V3.Address.Platform.Threshold { .init(contract: contract) }
}

extension Mailgun.Path.V3.Address.Platform.Threshold {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiGetThresholdResp { try await self.contract.v3.address.platform.threshold.get() }
}
