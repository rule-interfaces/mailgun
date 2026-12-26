import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Template {
    public struct Copy: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
    }
}

extension Mailgun.Path.V3.Item.Template {
    public var copy: Mailgun.Path.V3.Item.Template.Copy { .init(contract: contract, domainName: domainName, templateName: templateName) }
}

extension Mailgun.Path.V3.Item.Template.Copy {
    public func replace(
        requests: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest],
        sourceVersions: [String]? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiTemplateCopyResponse {
        try await self.contract.v3.templates.copy.replace(
            domainName: self.domainName,
            templateName: self.templateName,
            MailgunContracts1.V3.Templates.Copy.Request.Replace(requests: requests, sourceVersions: sourceVersions)
        )
    }
}
