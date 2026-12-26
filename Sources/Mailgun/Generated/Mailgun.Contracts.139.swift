public import Mailgun_Types

extension Mailgun.Path.V4 {
    public struct Authority: Sendable {
        package let contract: MailgunContracts.API
        package let authorityName: String
    }
}

extension Mailgun.Path.V4 {
    public func authority(_ authorityName: String) -> Mailgun.Path.V4.Authority { .init(contract: contract, authorityName: authorityName) }
}
