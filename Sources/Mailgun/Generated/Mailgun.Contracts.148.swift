import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Template {
    public struct Version: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
        package let versionName: String
    }
}

extension Mailgun.Path.V4.Template {
    public func version(_ versionName: String) -> Mailgun.Path.V4.Template.Version { .init(contract: contract, templateName: templateName, versionName: versionName) }
}

extension Mailgun.Path.V4.Template.Version {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
        try await self.contract.v4.templates.versions.get(templateName: self.templateName, versionName: self.versionName)
    }

    public func replace(
        template: String? = nil,
        comment: String? = nil,
        active: String? = nil,
        headers: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v4.templates.versions.replace(
            templateName: self.templateName,
            versionName: self.versionName,
            MailgunContracts2.V4.Templates.Versions.Request.Replace(template: template, comment: comment, active: active, headers: headers)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v4.templates.versions.delete(templateName: self.templateName, versionName: self.versionName)
    }
}
