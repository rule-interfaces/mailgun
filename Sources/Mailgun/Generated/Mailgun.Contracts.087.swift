public import JSON
public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ListAddress {
    public struct MemberAddress: Sendable {
        package let contract: MailgunContracts.API
        package let listAddress: String
        package let memberAddress: String
    }
}

extension Mailgun.Path.V3.ListAddress {
    public func memberAddress(_ memberAddress: String) -> Mailgun.Path.V3.ListAddress.MemberAddress { .init(contract: contract, listAddress: listAddress, memberAddress: memberAddress) }
}

extension Mailgun.Path.V3.ListAddress.MemberAddress {
    public func get() async throws(Mailgun.Failure) -> Mailgun.ListMemberResponse { try await self.contract.v3.lists.members.get(listAddress: self.listAddress, memberAddress: self.memberAddress) }

    public func replace(
        address: String? = nil,
        name: String? = nil,
        vars: Mailgun.Encoded<JSON>? = nil,
        subscribed: Bool? = nil
    ) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.Replace {
        try await self.contract.v3.lists.members.replace(
            listAddress: self.listAddress,
            memberAddress: self.memberAddress,
            MailgunContracts1.V3.Lists.Members.Request.Replace(address: address, name: name, vars: vars, subscribed: subscribed)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.Delete {
        try await self.contract.v3.lists.members.delete(listAddress: self.listAddress, memberAddress: self.memberAddress)
    }
}
