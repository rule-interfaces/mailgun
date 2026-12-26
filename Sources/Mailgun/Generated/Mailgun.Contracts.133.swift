public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import JSON
import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Address.Validate.Bulk {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let listId: String
    }
}

extension Mailgun.Path.V4.Address.Validate.Bulk {
    public func callAsFunction(_ listId: String) -> Mailgun.Path.V4.Address.Validate.Bulk.Item { .init(contract: contract, listId: listId) }
}

extension Mailgun.Path.V4.Address.Validate.Bulk.Item {
    public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
        try await self.contract.v4.address.validate.bulk.get(listId: self.listId, MailgunContracts2.V4.Address.Validate.Bulk.Request.GetListIdHeaders(xMailgunAccountId: xMailgunAccountId))
    }

    public func update(file: HTTP.Body.Multipart.File) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiBulkPostResponse {
        try await self.contract.v4.address.validate.bulk.update(listId: self.listId, MailgunContracts2.V4.Address.Validate.Bulk.Request.Update(file: file))
    }

    public func delete(xMailgunAccountId: String) async throws(Mailgun.Failure) -> [String: JSON] {
        try await self.contract.v4.address.validate.bulk.delete(listId: self.listId, MailgunContracts2.V4.Address.Validate.Bulk.Request.DeleteHeaders(xMailgunAccountId: xMailgunAccountId))
    }

    public func options(xMailgunAccountId: String) async throws(Mailgun.Failure) -> String {
        try await self.contract.v4.address.validate.bulk.options(listId: self.listId, MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders(xMailgunAccountId: xMailgunAccountId))
    }
}
