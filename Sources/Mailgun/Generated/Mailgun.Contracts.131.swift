import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Address {
    public struct Validate: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V4.Address {
    public var validate: Mailgun.Path.V4.Address.Validate { .init(contract: contract) }
}

extension Mailgun.Path.V4.Address.Validate {
    public func get(address: String, providerLookup: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.Validation {
        try await self.contract.v4.address.validate.get(MailgunContracts2.V4.Address.Validate.Request.GetQuery(address: address, providerLookup: providerLookup))
    }
}
