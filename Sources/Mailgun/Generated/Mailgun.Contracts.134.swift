import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Address.Validate {
    public struct Preview: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V4.Address.Validate {
    public var preview: Mailgun.Path.V4.Address.Validate.Preview { .init(contract: contract) }
}

extension Mailgun.Path.V4.Address.Validate.Preview {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiListPreviewResponse { try await self.contract.v4.address.validate.preview.get() }
}
