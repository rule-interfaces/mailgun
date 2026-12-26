import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Analytics {
    public struct Tags: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Analytics {
    public var tags: Mailgun.Path.V1.Analytics.Tags { .init(contract: contract) }
}

extension Mailgun.Path.V1.Analytics.Tags {
    public func create(
        pagination: Mailgun.GithubComMailgunTagsApiPkgApiModelPagination? = nil,
        includeSubaccounts: Bool? = nil,
        includeMetrics: Bool? = nil,
        tag: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTagsApiPkgApiModelTagsResponse {
        try await self.contract.v1.analytics.tags.create(
            MailgunContracts2.V1.Analytics.Tags.Request.Create(pagination: pagination, includeSubaccounts: includeSubaccounts, includeMetrics: includeMetrics, tag: tag)
        )
    }

    public func replace(tag: String? = nil, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.analytics.tags.replace(MailgunContracts2.V1.Analytics.Tags.Request.Replace(tag: tag, description: description))
    }

    public func delete(tag: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.analytics.tags.delete(MailgunContracts2.V1.Analytics.Tags.Request.Delete(tag: tag))
    }
}
