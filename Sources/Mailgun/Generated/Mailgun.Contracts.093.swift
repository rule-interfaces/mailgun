import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Unsubscribes: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item {
    public var unsubscribes: Mailgun.Path.V3.Item.Unsubscribes { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Unsubscribes {
    public func list(limit: Int64? = nil, page: String? = nil, address: String? = nil, term: String? = nil) async throws(Mailgun.Failure) -> Mailgun.UnsubscribePage {
        try await self.contract.v3.unsubscribes.list(domainName: self.domainName, MailgunContracts1.V3.Unsubscribes.Request.ListQuery(limit: limit, page: page, address: address, term: term))
    }

    public func create(_ request: [Mailgun.Unsubscribe]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.unsubscribes.create(domainName: self.domainName, request)
    }

    public func clear() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.unsubscribes.clear(domainName: self.domainName) }
}
