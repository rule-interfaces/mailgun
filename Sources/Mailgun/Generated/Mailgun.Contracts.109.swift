public import Mailgun_Types

extension Mailgun.Path.V3.Item.Template {
    public struct Rename: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let templateName: String
    }
}

extension Mailgun.Path.V3.Item.Template {
    public var rename: Mailgun.Path.V3.Item.Template.Rename { .init(contract: contract, domainName: domainName, templateName: templateName) }
}
