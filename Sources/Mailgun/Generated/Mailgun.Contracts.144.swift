import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4 {
    public struct Template: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
    }
}

extension Mailgun.Path.V4 {
    public func template(_ templateName: String) -> Mailgun.Path.V4.Template { .init(contract: contract, templateName: templateName) }
}

extension Mailgun.Path.V4.Template {
    public func get(active: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
        try await self.contract.v4.templates.get(templateName: self.templateName, MailgunContracts2.V4.Templates.Request.GetTemplateNameQuery(active: active))
    }

    public func replace(description: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v4.templates.replace(templateName: self.templateName, MailgunContracts2.V4.Templates.Request.Replace(description: description))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v4.templates.delete(templateName: self.templateName)
    }
}
