public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct ListAddress: Sendable {
        package let contract: MailgunContracts.API
        package let listAddress: String
    }
}

extension Mailgun.Path.V3 {
    public func listAddress(_ listAddress: String) -> Mailgun.Path.V3.ListAddress { .init(contract: contract, listAddress: listAddress) }
}

extension Mailgun.Path.V3.ListAddress {
    public func membersJson(members: MailgunContracts1.V3.Lists.Request.MembersJsonQuery.Members, upsert: Bool? = nil) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.MembersJson {
        try await self.contract.v3.lists.membersJson(listAddress: self.listAddress, MailgunContracts1.V3.Lists.Request.MembersJsonQuery(members: members, upsert: upsert))
    }

    public func membersCsv(subscribed: Bool? = nil, upsert: Bool? = nil, members: String? = nil) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.MembersCsv {
        try await self.contract.v3.lists.membersCsv(listAddress: self.listAddress, MailgunContracts1.V3.Lists.Request.MembersCsv(subscribed: subscribed, upsert: upsert, members: members))
    }

    public func get() async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Get { try await self.contract.v3.lists.get(listAddress: self.listAddress) }

    public func replace(
        address: String? = nil,
        description: String? = nil,
        name: String? = nil,
        accessLevel: String? = nil,
        replyReference: String? = nil,
        listId: String? = nil
    ) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Replace {
        try await self.contract.v3.lists.replace(
            listAddress: self.listAddress,
            MailgunContracts1.V3.Lists.Request.Replace(address: address, description: description, name: name, accessLevel: accessLevel, replyReference: replyReference, listId: listId)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Delete { try await self.contract.v3.lists.delete(listAddress: self.listAddress) }
}
