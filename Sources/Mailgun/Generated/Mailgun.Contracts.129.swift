public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4 {
    public struct Templates: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V4 {
    public var templates: Mailgun.Path.V4.Templates { .init(contract: contract) }
}

extension Mailgun.Path.V4.Templates {
    public func get(
        page: MailgunContracts2.V4.Templates.Request.GetQuery.Page? = nil,
        limit: Int64? = nil,
        p: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse {
        try await self.contract.v4.templates.get(MailgunContracts2.V4.Templates.Request.GetQuery(page: page, limit: limit, p: p))
    }

    public func create(
        name: String,
        description: String? = nil,
        createdBy: String? = nil,
        template: String? = nil,
        tag: String? = nil,
        comment: String? = nil,
        headers: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse {
        try await self.contract.v4.templates.create(
            MailgunContracts2.V4.Templates.Request.Create(name: name, description: description, createdBy: createdBy, template: template, tag: tag, comment: comment, headers: headers)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v4.templates.delete() }
}
