public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Lists: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var lists: Mailgun.Path.V3.Lists { .init(contract: contract) }
}

extension Mailgun.Path.V3.Lists {
    public func list(limit: String? = nil, skip: String? = nil, address: String? = nil) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.List {
        try await self.contract.v3.lists.list(MailgunContracts1.V3.Lists.Request.ListQuery(limit: limit, skip: skip, address: address))
    }

    public func create(
        address: String,
        name: String? = nil,
        description: String? = nil,
        accessLevel: String? = nil,
        replyPreference: String? = nil
    ) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Create {
        try await self.contract.v3.lists.create(
            MailgunContracts1.V3.Lists.Request.Create(address: address, name: name, description: description, accessLevel: accessLevel, replyPreference: replyPreference)
        )
    }
}
