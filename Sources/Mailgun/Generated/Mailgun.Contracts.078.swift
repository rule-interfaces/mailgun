import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Address.Private {
    public struct Parse: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address.Private {
    public var parse: Mailgun.Path.V3.Address.Private.Parse { .init(contract: contract) }
}

extension Mailgun.Path.V3.Address.Private.Parse {
    public func get(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
        try await self.contract.v3.address.`private`.parse.get(MailgunContracts1.V3.Address.Private.Parse.Request.GetQuery(addresses: addresses, syntaxOnly: syntaxOnly))
    }

    public func create(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
        try await self.contract.v3.address.`private`.parse.create(MailgunContracts1.V3.Address.Private.Parse.Request.CreateQuery(addresses: addresses, syntaxOnly: syntaxOnly))
    }
}
