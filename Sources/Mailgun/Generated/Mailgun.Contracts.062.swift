import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.IpWarmups {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let addr: String
    }
}

extension Mailgun.Path.V3.IpWarmups {
    public func callAsFunction(_ addr: String) -> Mailgun.Path.V3.IpWarmups.Item { .init(contract: contract, addr: addr) }
}

extension Mailgun.Path.V3.IpWarmups.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ipWarmups.get(addr: self.addr) }

    public func update() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ipWarmups.update(addr: self.addr) }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ipWarmups.delete(addr: self.addr) }
}
