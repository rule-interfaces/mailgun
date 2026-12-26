public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Analytics {
    public struct Metrics: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Analytics {
    public var metrics: Mailgun.Path.V1.Analytics.Metrics { .init(contract: contract) }
}

extension Mailgun.Path.V1.Analytics.Metrics {
    public func create(
        start: String? = nil,
        end: String? = nil,
        resolution: String? = nil,
        duration: String? = nil,
        dimensions: [MailgunContracts2.V1.Analytics.Metrics.Request.Create.Dimensions]? = nil,
        metrics: [String]? = nil,
        filter: MailgunContracts2.V1.Analytics.Metrics.Request.Create.Filter? = nil,
        includeSubaccounts: Bool? = nil,
        includeAggregates: Bool? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAnalyticsInternalApiRegularMetricsResponse {
        try await self.contract.v1.analytics.metrics.create(
            MailgunContracts2.V1.Analytics.Metrics.Request.Create(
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
