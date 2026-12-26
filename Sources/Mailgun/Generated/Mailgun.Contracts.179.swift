import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Thresholds.Limits {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.Thresholds.Limits {
    public func callAsFunction(_ name: String) -> Mailgun.Path.V1.Thresholds.Limits.Item { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V1.Thresholds.Limits.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem { try await self.contract.v1.thresholds.limits.get(name: self.name) }

    public func replace(
        name: String,
        metric: String,
        comparator: String,
        limit: String,
        dimension: String,
        period: String? = nil,
        description: String? = nil,
        filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.thresholds.limits.replace(
            name: self.name,
            MailgunContracts2.V1.Thresholds.Limits.Request.Replace(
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

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.thresholds.limits.delete(name: self.name) }
}
