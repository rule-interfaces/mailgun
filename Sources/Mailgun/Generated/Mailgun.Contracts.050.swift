import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips {
    public struct ItemStep: Sendable {
        package let contract: MailgunContracts.API
        package let addr: String
    }
}

extension Mailgun.Path.V3.Ips {
    public func callAsFunction(_ addr: String) -> Mailgun.Path.V3.Ips.ItemStep { .init(contract: contract, addr: addr) }
}

extension Mailgun.Path.V3.Ips.ItemStep {
    public func ipBand(ipBand: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.ips.ipBand(addr: self.addr, MailgunContracts1.V3.Ips.RequestValues.IpBand(ipBand: ipBand))
    }
}
