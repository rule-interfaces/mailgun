import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ListAddress.Members {
    public struct Pages: Sendable {
        package let contract: MailgunContracts.API
        package let listAddress: String
    }
}

extension Mailgun.Path.V3.ListAddress.Members {
    public var pages: Mailgun.Path.V3.ListAddress.Members.Pages { .init(contract: contract, listAddress: listAddress) }
}

extension Mailgun.Path.V3.ListAddress.Members.Pages {
    public func get(subscribed: Bool? = nil, limit: Int64? = nil, address: String? = nil, page: String? = nil) async throws(Mailgun.Failure) -> Mailgun.PaginateListMemberResponse {
        try await self.contract.v3.lists.members.pages.get(
            listAddress: self.listAddress,
            MailgunContracts1.V3.Lists.Members.Pages.Request.GetQuery(subscribed: subscribed, limit: limit, address: address, page: page)
        )
    }
}
