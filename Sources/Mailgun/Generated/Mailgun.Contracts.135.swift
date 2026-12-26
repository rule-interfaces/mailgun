import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Address.Validate.Preview {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let listId: String
    }
}

extension Mailgun.Path.V4.Address.Validate.Preview {
    public func callAsFunction(_ listId: String) -> Mailgun.Path.V4.Address.Validate.Preview.Item { .init(contract: contract, listId: listId) }
}

extension Mailgun.Path.V4.Address.Validate.Preview.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsModelsPreview { try await self.contract.v4.address.validate.preview.get(listId: self.listId) }

    public func update() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse { try await self.contract.v4.address.validate.preview.update(listId: self.listId) }

    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse {
        try await self.contract.v4.address.validate.preview.replace(listId: self.listId)
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse { try await self.contract.v4.address.validate.preview.delete(listId: self.listId) }
}
