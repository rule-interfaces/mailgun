public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Thresholds.Alerts {
    public struct Send: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Thresholds.Alerts {
    public var send: Mailgun.Path.V1.Thresholds.Alerts.Send { .init(contract: contract) }
}

extension Mailgun.Path.V1.Thresholds.Alerts.Send {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertListResponse { try await self.contract.v1.thresholds.alerts.send.get() }

    public func create(
        name: String,
        metric: String,
        comparator: String,
        limit: String,
        dimension: String,
        period: String? = nil,
        description: String? = nil,
        alertChannels: [MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create.AlertChannels]? = nil,
        filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertItem {
        try await self.contract.v1.thresholds.alerts.send.create(
            MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create(
                name: name,
                metric: metric,
                comparator: comparator,
                limit: limit,
                dimension: dimension,
                period: period,
                description: description,
                alertChannels: alertChannels,
                filters: filters
            )
        )
    }
}
