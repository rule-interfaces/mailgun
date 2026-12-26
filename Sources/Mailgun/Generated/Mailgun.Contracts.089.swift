public import JSON
import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.List {
    public struct Validate: Sendable {
        package let contract: MailgunContracts.API
        package let listId: String
    }
}

extension Mailgun.Path.V3.List {
    public var validate: Mailgun.Path.V3.List.Validate { .init(contract: contract, listId: listId) }
}

extension Mailgun.Path.V3.List.Validate {
    public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
        try await self.contract.v3.lists.validate.get(listId: self.listId, MailgunContracts1.V3.Lists.Validate.Request.GetHeaders(xMailgunAccountId: xMailgunAccountId))
    }

    public func create(xMailgunAccountId: String) async throws(Mailgun.Failure) -> [String: JSON] {
        try await self.contract.v3.lists.validate.create(listId: self.listId, MailgunContracts1.V3.Lists.Validate.Request.CreateHeaders(xMailgunAccountId: xMailgunAccountId))
    }

    public func delete(xMailgunAccountId: String) async throws(Mailgun.Failure) -> [String: JSON] {
        try await self.contract.v3.lists.validate.delete(listId: self.listId, MailgunContracts1.V3.Lists.Validate.Request.DeleteHeaders(xMailgunAccountId: xMailgunAccountId))
    }
}
