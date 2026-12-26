import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Key: Sendable {
        package let contract: MailgunContracts.API
        package let keyId: String
    }
}

extension Mailgun.Path.V1 {
    public func key(_ keyId: String) -> Mailgun.Path.V1.Key { .init(contract: contract, keyId: keyId) }
}

extension Mailgun.Path.V1.Key {
    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.keys.delete(keyId: self.keyId) }
}
