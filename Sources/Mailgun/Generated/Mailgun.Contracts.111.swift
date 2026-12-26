public import Mailgun_Types

extension Mailgun.Path.V3.Item.Template.Version {
    public struct Copy: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
        package let versionName: String
    }
}

extension Mailgun.Path.V3.Item.Template.Version {
    public var copy: Mailgun.Path.V3.Item.Template.Version.Copy { .init(contract: contract, domainName: domainName, templateName: templateName, versionName: versionName) }
}
