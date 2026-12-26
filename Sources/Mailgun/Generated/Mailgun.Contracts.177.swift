public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Thresholds.Alerts.Send {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.Thresholds.Alerts.Send {
    public func callAsFunction(_ name: String) -> Mailgun.Path.V1.Thresholds.Alerts.Send.Item { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V1.Thresholds.Alerts.Send.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertItem { try await self.contract.v1.thresholds.alerts.send.get(name: self.name) }

    public func replace(
        name: String,
        metric: String,
        comparator: String,
        limit: String,
        dimension: String,
        period: String? = nil,
        description: String? = nil,
        alertChannels: [MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace.AlertChannels]? = nil,
        filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.thresholds.alerts.send.replace(
            name: self.name,
            MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace(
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

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.thresholds.alerts.send.delete(name: self.name) }
}
