import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Template {
    public struct Copy: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
    }
}

extension Mailgun.Path.V4.Template {
    public var copy: Mailgun.Path.V4.Template.Copy { .init(contract: contract, templateName: templateName) }
}

extension Mailgun.Path.V4.Template.Copy {
    public func replace(
        requests: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest],
        sourceVersions: [String]? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiTemplateCopyResponse {
        try await self.contract.v4.templates.copy.replace(templateName: self.templateName, MailgunContracts2.V4.Templates.Copy.Request.Replace(requests: requests, sourceVersions: sourceVersions))
    }
}
