import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Address {
    public struct Parse: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address {
    public var parse: Mailgun.Path.V3.Address.Parse { .init(contract: contract) }
}

extension Mailgun.Path.V3.Address.Parse {
    public func get(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
        try await self.contract.v3.address.parse.get(MailgunContracts1.V3.Address.Parse.Request.GetQuery(addresses: addresses, syntaxOnly: syntaxOnly))
    }

    public func create(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
        try await self.contract.v3.address.parse.create(MailgunContracts1.V3.Address.Parse.Request.CreateQuery(addresses: addresses, syntaxOnly: syntaxOnly))
    }
}
