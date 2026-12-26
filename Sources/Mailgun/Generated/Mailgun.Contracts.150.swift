import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Template.Version {
    public struct NewVersion: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
        package let versionName: String
        package let newVersionName: String
    }
}

extension Mailgun.Path.V4.Template.Version {
    public func newVersion(_ newVersionName: String) -> Mailgun.Path.V4.Template.Version.NewVersion {
        .init(contract: contract, templateName: templateName, versionName: versionName, newVersionName: newVersionName)
    }
}

extension Mailgun.Path.V4.Template.Version.NewVersion {
    public func replace(comment: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiVersionCopyResponse {
        try await self.contract.v4.templates.versions.copy.replace(
            templateName: self.templateName,
            versionName: self.versionName,
            newVersionName: self.newVersionName,
            MailgunContracts2.V4.Templates.Versions.Copy.Request.ReplaceQuery(comment: comment)
        )
    }
}
