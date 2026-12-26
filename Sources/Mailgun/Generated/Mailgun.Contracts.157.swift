public import Mailgun_Types

extension Mailgun.Path.V1.DkimManagement {
    public struct Domains: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.DkimManagement {
    public var domains: Mailgun.Path.V1.DkimManagement.Domains { .init(contract: contract) }
}
