import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Address.Validate {
    public struct Bulk: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V4.Address.Validate {
    public var bulk: Mailgun.Path.V4.Address.Validate.Bulk { .init(contract: contract) }
}

extension Mailgun.Path.V4.Address.Validate.Bulk {
    public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
        try await self.contract.v4.address.validate.bulk.get(MailgunContracts2.V4.Address.Validate.Bulk.Request.GetHeaders(xMailgunAccountId: xMailgunAccountId))
    }

    public func options(xMailgunAccountId: String) async throws(Mailgun.Failure) -> String {
        try await self.contract.v4.address.validate.bulk.options(MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsHeaders(xMailgunAccountId: xMailgunAccountId))
    }
}
