public import Mailgun_Types

extension Mailgun.Path.V3.IpPools.Item {
    public struct Ips: Sendable {
        package let contract: MailgunContracts.API
        package let poolId: String
    }
}

extension Mailgun.Path.V3.IpPools.Item {
    public var ips: Mailgun.Path.V3.IpPools.Item.Ips { .init(contract: contract, poolId: poolId) }
}
