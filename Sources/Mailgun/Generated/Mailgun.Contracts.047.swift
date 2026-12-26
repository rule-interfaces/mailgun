import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips {
    public struct Subaccounts: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips {
    public var subaccounts: Mailgun.Path.V3.Ips.Subaccounts { .init(contract: contract) }
}

extension Mailgun.Path.V3.Ips.Subaccounts {
    public func update() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ips.subaccounts.update() }
}
