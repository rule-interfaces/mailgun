import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Address.Validate {
    public struct Jobs: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V4.Address.Validate {
    public var jobs: Mailgun.Path.V4.Address.Validate.Jobs { .init(contract: contract) }
}

extension Mailgun.Path.V4.Address.Validate.Jobs {
    public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
        try await self.contract.v4.address.validate.jobs.get(MailgunContracts2.V4.Address.Validate.Jobs.Request.GetHeaders(xMailgunAccountId: xMailgunAccountId))
    }
}
