public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Routes: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var routes: Mailgun.Path.V3.Routes { .init(contract: contract) }
}

extension Mailgun.Path.V3.Routes {
    public func list(skip: String? = nil, limit: String? = nil) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Routes.Reply.List {
        try await self.contract.v3.routes.list(MailgunContracts1.V3.Routes.Request.ListQuery(skip: skip, limit: limit))
    }

    public func create(expression: String, priority: Int64? = nil, description: String? = nil, action: [String]? = nil) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Routes.Reply.Create {
        try await self.contract.v3.routes.create(MailgunContracts1.V3.Routes.Request.Create(expression: expression, priority: priority, description: description, action: action))
    }
}
