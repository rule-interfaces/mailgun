import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Template {
    public struct NewTemplate: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
        package let newTemplateName: String
    }
}

extension Mailgun.Path.V4.Template {
    public func newTemplate(_ newTemplateName: String) -> Mailgun.Path.V4.Template.NewTemplate { .init(contract: contract, templateName: templateName, newTemplateName: newTemplateName) }
}

extension Mailgun.Path.V4.Template.NewTemplate {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v4.templates.rename.replace(templateName: self.templateName, newTemplateName: self.newTemplateName)
    }
}
