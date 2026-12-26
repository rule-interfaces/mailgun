public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Routes {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let id: String
    }
}

extension Mailgun.Path.V3.Routes {
    public func callAsFunction(_ id: String) -> Mailgun.Path.V3.Routes.Item { .init(contract: contract, id: id) }
}

extension Mailgun.Path.V3.Routes.Item {
    public func get() async throws(Mailgun.Failure) -> MailgunContracts1.V3.Routes.Reply.Get { try await self.contract.v3.routes.get(id: self.id) }

    public func replace(
        id: String? = nil,
        priority: Int64? = nil,
        description: String? = nil,
        expression: String? = nil,
        action: [String]? = nil
    ) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Routes.Reply.Replace {
        try await self.contract.v3.routes.replace(
            id: self.id,
            MailgunContracts1.V3.Routes.Request.Replace(id: id, priority: priority, description: description, expression: expression, action: action)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> MailgunContracts1.V3.Routes.Reply.Delete { try await self.contract.v3.routes.delete(id: self.id) }
}
