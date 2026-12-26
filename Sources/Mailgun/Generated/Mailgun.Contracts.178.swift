import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Thresholds {
    public struct Limits: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Thresholds {
    public var limits: Mailgun.Path.V1.Thresholds.Limits { .init(contract: contract) }
}

extension Mailgun.Path.V1.Thresholds.Limits {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitListResponse { try await self.contract.v1.thresholds.limits.get() }

    public func create(
        name: String,
        metric: String,
        comparator: String,
        limit: String,
        dimension: String,
        period: String? = nil,
        description: String? = nil,
        filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem {
        try await self.contract.v1.thresholds.limits.create(
            MailgunContracts2.V1.Thresholds.Limits.Request.Create(
                name: name,
                metric: metric,
                comparator: comparator,
                limit: limit,
                dimension: dimension,
                period: period,
                description: description,
                filters: filters
            )
        )
    }
}
