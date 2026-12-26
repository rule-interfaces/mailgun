public import Mailgun_Types

extension Mailgun.Path.V4.Template {
    public struct Rename: Sendable {
        package let contract: MailgunContracts.API
        package let templateName: String
    }
}

extension Mailgun.Path.V4.Template {
    public var rename: Mailgun.Path.V4.Template.Rename { .init(contract: contract, templateName: templateName) }
}
