import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Bounces: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item {
    public var bounces: Mailgun.Path.V3.Item.Bounces { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Bounces {
    public func list(limit: Int64? = nil, page: String? = nil, term: String? = nil) async throws(Mailgun.Failure) -> Mailgun.BouncePage {
        try await self.contract.v3.bounces.list(domainName: self.domainName, MailgunContracts1.V3.Bounces.Request.ListQuery(limit: limit, page: page, term: term))
    }

    public func create(_ request: [Mailgun.Bounce]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.bounces.create(domainName: self.domainName, request) }

    public func clear() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.bounces.clear(domainName: self.domainName) }
}
