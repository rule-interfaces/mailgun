import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Envelopes: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item {
    public var envelopes: Mailgun.Path.V3.Item.Envelopes { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Envelopes {
    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.envelopes.delete(domainName: self.domainName) }
}
