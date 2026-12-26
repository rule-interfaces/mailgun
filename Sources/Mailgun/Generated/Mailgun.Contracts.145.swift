public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Template {
    public struct Versions: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
    }
}

extension Mailgun.Path.V4.Template {
    public var versions: Mailgun.Path.V4.Template.Versions { .init(contract: contract, templateName: templateName) }
}

extension Mailgun.Path.V4.Template.Versions {
    public func get(
        page: MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery.Page? = nil,
        limit: Int64? = nil,
        p: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetVersionsPageResponse {
        try await self.contract.v4.templates.versions.get(templateName: self.templateName, MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery(page: page, limit: limit, p: p))
    }

    public func create(
        template: String,
        tag: String,
        comment: String? = nil,
        active: String? = nil,
        headers: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse {
        try await self.contract.v4.templates.versions.create(
            templateName: self.templateName,
            MailgunContracts2.V4.Templates.Versions.Request.Create(template: template, tag: tag, comment: comment, active: active, headers: headers)
        )
    }
}
