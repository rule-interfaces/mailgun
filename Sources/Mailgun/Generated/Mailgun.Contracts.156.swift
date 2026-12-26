public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct DkimManagement: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var dkimManagement: Mailgun.Path.V1.DkimManagement { .init(contract: contract) }
}
