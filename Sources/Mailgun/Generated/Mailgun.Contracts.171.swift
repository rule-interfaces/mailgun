public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Analytics {
    public struct Logs: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Analytics {
    public var logs: Mailgun.Path.V1.Analytics.Logs { .init(contract: contract) }
}

extension Mailgun.Path.V1.Analytics.Logs {
    public func create(
        duration: String,
        start: String? = nil,
        end: String? = nil,
        events: [MailgunContracts2.V1.Analytics.Logs.Request.Create.Events]? = nil,
        metricEvents: [MailgunContracts2.V1.Analytics.Logs.Request.Create.MetricEvents]? = nil,
        filter: MailgunContracts2.V1.Analytics.Logs.Request.Create.Filter? = nil,
        includeSubaccounts: Bool? = nil,
        includeTotals: Bool? = nil,
        pagination: Mailgun.GithubComMailgunLogsApiPkgApiModelPagination? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunLogsApiPkgApiModelLogsResponse {
        try await self.contract.v1.analytics.logs.create(
            MailgunContracts2.V1.Analytics.Logs.Request.Create(
                duration: duration,
                start: start,
                end: end,
                events: events,
                metricEvents: metricEvents,
                filter: filter,
                includeSubaccounts: includeSubaccounts,
                includeTotals: includeTotals,
                pagination: pagination
            )
        )
    }
}
