public import Mailgun_Types

extension Mailgun.Path.V2 {
    public struct BounceClassification: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V2 {
    public var bounceClassification: Mailgun.Path.V2.BounceClassification { .init(contract: contract) }
}
