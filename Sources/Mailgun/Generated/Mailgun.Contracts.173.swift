import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Analytics.Tags {
    public struct Limits: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Analytics.Tags {
    public var limits: Mailgun.Path.V1.Analytics.Tags.Limits { .init(contract: contract) }
}

extension Mailgun.Path.V1.Analytics.Tags.Limits {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTagsApiPkgApiModelTagLimitCountResponse { try await self.contract.v1.analytics.tags.limits.get() }
}
