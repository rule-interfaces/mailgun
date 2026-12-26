import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Template {
    public struct Version: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
        package let versionName: String
    }
}

extension Mailgun.Path.V3.Item.Template {
    public func version(_ versionName: String) -> Mailgun.Path.V3.Item.Template.Version { .init(contract: contract, domainName: domainName, templateName: templateName, versionName: versionName) }
}

extension Mailgun.Path.V3.Item.Template.Version {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
        try await self.contract.v3.templates.versions.get(domainName: self.domainName, templateName: self.templateName, versionName: self.versionName)
    }

    public func replace(
        template: String? = nil,
        comment: String? = nil,
        active: String? = nil,
        headers: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v3.templates.versions.replace(
            domainName: self.domainName,
            templateName: self.templateName,
            versionName: self.versionName,
            MailgunContracts1.V3.Templates.Versions.Request.Replace(template: template, comment: comment, active: active, headers: headers)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v3.templates.versions.delete(domainName: self.domainName, templateName: self.templateName, versionName: self.versionName)
    }
}
