public import Mailgun_Types

extension Mailgun.Path.V3.Domains {
    public struct DynamicPools: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Domains {
    public var dynamicPools: Mailgun.Path.V3.Domains.DynamicPools { .init(contract: contract) }
}
