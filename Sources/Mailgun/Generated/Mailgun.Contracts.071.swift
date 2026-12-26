import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Lists {
    public struct Pages: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Lists {
    public var pages: Mailgun.Path.V3.Lists.Pages { .init(contract: contract) }
}

extension Mailgun.Path.V3.Lists.Pages {
    public func get(limit: Int64? = nil) async throws(Mailgun.Failure) -> Mailgun.PaginateMailingListResponse {
        try await self.contract.v3.lists.pages.get(MailgunContracts1.V3.Lists.Pages.Request.GetQuery(limit: limit))
    }
}
