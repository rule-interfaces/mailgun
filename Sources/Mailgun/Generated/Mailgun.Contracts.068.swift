public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Routes {
    public struct Match: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Routes {
    public var match: Mailgun.Path.V3.Routes.Match { .init(contract: contract) }
}

extension Mailgun.Path.V3.Routes.Match {
    public func get(address: String) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Routes.Match.Reply.Get {
        try await self.contract.v3.routes.match.get(MailgunContracts1.V3.Routes.Match.Request.GetQuery(address: address))
    }
}
