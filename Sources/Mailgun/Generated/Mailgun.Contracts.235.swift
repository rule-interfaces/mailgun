public import JSON
public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V2.BounceClassification {
    public struct Metrics: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V2.BounceClassification {
    public var metrics: Mailgun.Path.V2.BounceClassification.Metrics { .init(contract: contract) }
}

extension Mailgun.Path.V2.BounceClassification.Metrics {
    public func create(
        start: JSON? = nil,
        end: JSON? = nil,
        resolution: String? = nil,
        duration: String? = nil,
        dimensions: [MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Dimensions]? = nil,
        metrics: [String]? = nil,
        filter: MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Filter? = nil,
        includeSubaccounts: Bool? = nil,
        pagination: MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Pagination? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBounceClassificationInternalApiMetricsResponse {
        try await self.contract.v2.bounceClassification.metrics.create(
            MailgunContracts2.V2.BounceClassification.Metrics.Request.Create(
                start: start,
                end: end,
                resolution: resolution,
                duration: duration,
                dimensions: dimensions,
                metrics: metrics,
                filter: filter,
                includeSubaccounts: includeSubaccounts,
                pagination: pagination
            )
        )
    }
}
