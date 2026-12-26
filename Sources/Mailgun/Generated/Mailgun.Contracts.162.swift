public import Mailgun_Types

extension Mailgun.Path.V1.DynamicPools.Domains {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.DynamicPools.Domains {
    public func callAsFunction(_ name: String) -> Mailgun.Path.V1.DynamicPools.Domains.Item { .init(contract: contract, name: name) }
}
