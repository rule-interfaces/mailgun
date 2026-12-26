public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V2.Thresholds {
    public struct LimitsPrimary: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V2.Thresholds {
    public var limitsPrimary: Mailgun.Path.V2.Thresholds.LimitsPrimary { .init(contract: contract) }
}

extension Mailgun.Path.V2.Thresholds.LimitsPrimary {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker { try await self.contract.v2.thresholds.limitsPrimary.get() }

    public func create(
        alertChannels: [MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create.AlertChannels],
        warningPercOne: Int32? = nil,
        warningPercTwo: Int32? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker {
        try await self.contract.v2.thresholds.limitsPrimary.create(
            MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create(alertChannels: alertChannels, warningPercOne: warningPercOne, warningPercTwo: warningPercTwo)
        )
    }

    public func replace(
        alertChannels: [MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace.AlertChannels],
        warningPercOne: Int32? = nil,
        warningPercTwo: Int32? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker {
        try await self.contract.v2.thresholds.limitsPrimary.replace(
            MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace(alertChannels: alertChannels, warningPercOne: warningPercOne, warningPercTwo: warningPercTwo)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v2.thresholds.limitsPrimary.delete() }
}
