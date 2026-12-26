import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V2.Thresholds {
    public struct Limits: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V2.Thresholds {
    public var limits: Mailgun.Path.V2.Thresholds.Limits { .init(contract: contract) }
}

extension Mailgun.Path.V2.Thresholds.Limits {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalApiListTrackerListResponse { try await self.contract.v2.thresholds.limits.get() }

    public func create(metric: String, limit: String, subaccountId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker {
        try await self.contract.v2.thresholds.limits.create(MailgunContracts2.V2.Thresholds.Limits.Request.Create(metric: metric, limit: limit, subaccountId: subaccountId))
    }
}
