import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Template.Version {
    public struct NewVersion: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
        package let versionName: String
        package let newVersionName: String
    }
}

extension Mailgun.Path.V3.Item.Template.Version {
    public func newVersion(_ newVersionName: String) -> Mailgun.Path.V3.Item.Template.Version.NewVersion {
        .init(contract: contract, domainName: domainName, templateName: templateName, versionName: versionName, newVersionName: newVersionName)
    }
}

extension Mailgun.Path.V3.Item.Template.Version.NewVersion {
    public func replace(comment: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiVersionCopyResponse {
        try await self.contract.v3.templates.versions.copy.replace(
            domainName: self.domainName,
            templateName: self.templateName,
            versionName: self.versionName,
            newVersionName: self.newVersionName,
            MailgunContracts1.V3.Templates.Versions.Copy.Request.ReplaceQuery(comment: comment)
        )
    }
}
