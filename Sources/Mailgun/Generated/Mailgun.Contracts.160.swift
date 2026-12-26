public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct DynamicPools: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var dynamicPools: Mailgun.Path.V1.DynamicPools { .init(contract: contract) }
}
