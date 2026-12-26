import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.DkimManagement.Domains {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.DkimManagement.Domains {
    public func callAsFunction(_ name: String) -> Mailgun.Path.V1.DkimManagement.Domains.Item { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V1.DkimManagement.Domains.Item {
    public func rotate() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.dkimManagement.domains.rotate(name: self.name) }
}
