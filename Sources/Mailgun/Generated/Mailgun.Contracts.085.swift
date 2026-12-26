public import JSON
public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ListAddress {
    public struct Members: Sendable {
        package let contract: MailgunContracts.API
        package let listAddress: String
    }
}

extension Mailgun.Path.V3.ListAddress {
    public var members: Mailgun.Path.V3.ListAddress.Members { .init(contract: contract, listAddress: listAddress) }
}

extension Mailgun.Path.V3.ListAddress.Members {
    public func list(address: String? = nil, subscribed: Bool? = nil, limit: Int64? = nil, skip: Int64? = nil) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.List {
        try await self.contract.v3.lists.members.list(
            listAddress: self.listAddress,
            MailgunContracts1.V3.Lists.Members.Request.ListQuery(address: address, subscribed: subscribed, limit: limit, skip: skip)
        )
    }

    public func create(
        address: String? = nil,
        name: String? = nil,
        vars: Mailgun.Encoded<JSON>? = nil,
        subscribed: Bool? = nil,
        upsert: Bool? = nil
    ) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.Create {
        try await self.contract.v3.lists.members.create(
            listAddress: self.listAddress,
            MailgunContracts1.V3.Lists.Members.Request.Create(address: address, name: name, vars: vars, subscribed: subscribed, upsert: upsert)
        )
    }
}
