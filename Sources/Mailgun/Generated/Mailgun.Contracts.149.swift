public import Mailgun_Types

extension Mailgun.Path.V4.Template.Version {
    public struct Copy: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
        package let versionName: String
    }
}

extension Mailgun.Path.V4.Template.Version {
    public var copy: Mailgun.Path.V4.Template.Version.Copy { .init(contract: contract, templateName: templateName, versionName: versionName) }
}
