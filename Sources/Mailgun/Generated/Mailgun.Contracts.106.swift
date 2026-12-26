import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Template: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
    }
}

extension Mailgun.Path.V3.Item {
    public func template(_ templateName: String) -> Mailgun.Path.V3.Item.Template { .init(contract: contract, domainName: domainName, templateName: templateName) }
}

extension Mailgun.Path.V3.Item.Template {
    public func get(active: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
        try await self.contract.v3.templates.get(domainName: self.domainName, templateName: self.templateName, MailgunContracts1.V3.Templates.Request.GetDomainNameTemplateNameQuery(active: active))
    }

    public func replace(description: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v3.templates.replace(domainName: self.domainName, templateName: self.templateName, MailgunContracts1.V3.Templates.Request.Replace(description: description))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v3.templates.delete(domainName: self.domainName, templateName: self.templateName)
    }
}
