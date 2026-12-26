import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Template {
    public struct NewTemplate: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
        package let newTemplateName: String
    }
}

extension Mailgun.Path.V3.Item.Template {
    public func newTemplate(_ newTemplateName: String) -> Mailgun.Path.V3.Item.Template.NewTemplate {
        .init(contract: contract, domainName: domainName, templateName: templateName, newTemplateName: newTemplateName)
    }
}

extension Mailgun.Path.V3.Item.Template.NewTemplate {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
        try await self.contract.v3.templates.rename.replace(domainName: self.domainName, templateName: self.templateName, newTemplateName: self.newTemplateName)
    }
}
