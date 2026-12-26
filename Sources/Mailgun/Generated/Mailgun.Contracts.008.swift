public import Mailgun_Types

extension Mailgun.Path.V3.Domains.All {
    public struct DynamicPools: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Domains.All {
    public var dynamicPools: Mailgun.Path.V3.Domains.All.DynamicPools { .init(contract: contract) }
}
