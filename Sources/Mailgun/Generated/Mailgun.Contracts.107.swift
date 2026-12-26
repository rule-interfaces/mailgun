public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Template {
    public struct Versions: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
    }
}

extension Mailgun.Path.V3.Item.Template {
    public var versions: Mailgun.Path.V3.Item.Template.Versions { .init(contract: contract, domainName: domainName, templateName: templateName) }
}

extension Mailgun.Path.V3.Item.Template.Versions {
    public func get(
        page: MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery.Page? = nil,
        limit: Int64? = nil,
        p: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetVersionsPageResponse {
        try await self.contract.v3.templates.versions.get(
            domainName: self.domainName,
            templateName: self.templateName,
            MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery(page: page, limit: limit, p: p)
        )
    }

    public func create(
        template: String,
        tag: String,
        comment: String? = nil,
        active: String? = nil,
        headers: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse {
        try await self.contract.v3.templates.versions.create(
            domainName: self.domainName,
            templateName: self.templateName,
            MailgunContracts1.V3.Templates.Versions.Request.Create(template: template, tag: tag, comment: comment, active: active, headers: headers)
        )
    }
}
