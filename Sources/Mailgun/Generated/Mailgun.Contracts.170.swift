public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Analytics.Usage {
    public struct Metrics: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Analytics.Usage {
    public var metrics: Mailgun.Path.V1.Analytics.Usage.Metrics { .init(contract: contract) }
}

extension Mailgun.Path.V1.Analytics.Usage.Metrics {
    public func create(
        start: String? = nil,
        end: String? = nil,
        resolution: String? = nil,
        duration: String? = nil,
        dimensions: [MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Dimensions]? = nil,
        metrics: [MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Metrics]? = nil,
        filter: MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Filter? = nil,
        includeSubaccounts: Bool? = nil,
        includeAggregates: Bool? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAnalyticsInternalApiUsageMetricsResponse {
        try await self.contract.v1.analytics.usage.metrics.create(
            MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create(
                start: start,
                end: end,
                resolution: resolution,
                duration: duration,
                dimensions: dimensions,
                metrics: metrics,
                filter: filter,
                includeSubaccounts: includeSubaccounts,
                includeAggregates: includeAggregates
            )
        )
    }
}
