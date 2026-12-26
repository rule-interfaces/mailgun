public import Mailgun_Types

extension Mailgun.Path.V4.Authority {
    public struct Selector: Sendable {
        package let contract: MailgunContracts.API
        package let authorityName: String
        package let selector: String
    }
}

extension Mailgun.Path.V4.Authority {
    public func selector(_ selector: String) -> Mailgun.Path.V4.Authority.Selector { .init(contract: contract, authorityName: authorityName, selector: selector) }
}
