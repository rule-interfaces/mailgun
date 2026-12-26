import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Address.Private {
    public struct Validate: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address.Private {
    public var validate: Mailgun.Path.V3.Address.Private.Validate { .init(contract: contract) }
}

extension Mailgun.Path.V3.Address.Private.Validate {
    public func get(address: String, mailboxVerification: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response {
        try await self.contract.v3.address.`private`.validate.get(MailgunContracts1.V3.Address.Private.Validate.Request.GetQuery(address: address, mailboxVerification: mailboxVerification))
    }

    public func create(address: String, mailboxVerification: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response {
        try await self.contract.v3.address.`private`.validate.create(MailgunContracts1.V3.Address.Private.Validate.Request.CreateQuery(address: address, mailboxVerification: mailboxVerification))
    }
}
