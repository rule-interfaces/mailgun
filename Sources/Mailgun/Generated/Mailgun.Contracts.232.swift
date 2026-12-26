import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V2.Thresholds {
    public struct Metric: Sendable {
        package let contract: MailgunContracts.API
        package let metric: String
    }
}

extension Mailgun.Path.V2.Thresholds {
    public func metric(_ metric: String) -> Mailgun.Path.V2.Thresholds.Metric { .init(contract: contract, metric: metric) }
}

extension Mailgun.Path.V2.Thresholds.Metric {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker { try await self.contract.v2.thresholds.limits.get(metric: self.metric) }

    public func replace(metric: String, limit: String, subaccountId: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v2.thresholds.limits.replace(metric: self.metric, MailgunContracts2.V2.Thresholds.Limits.Request.Replace(metric: metric, limit: limit, subaccountId: subaccountId))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v2.thresholds.limits.delete(metric: self.metric) }
}
