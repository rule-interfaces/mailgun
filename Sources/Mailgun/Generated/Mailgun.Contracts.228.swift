public import Mailgun_Types

extension Mailgun.Path.V2 {
    public struct X509: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V2 {
    public var x509: Mailgun.Path.V2.X509 { .init(contract: contract) }
}
