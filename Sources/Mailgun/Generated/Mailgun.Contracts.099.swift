import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Complaints: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item {
    public var complaints: Mailgun.Path.V3.Item.Complaints { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Complaints {
    public func list(limit: Int64? = nil, page: String? = nil, address: String? = nil, term: String? = nil) async throws(Mailgun.Failure) -> Mailgun.ComplaintPage {
        try await self.contract.v3.complaints.list(domainName: self.domainName, MailgunContracts1.V3.Complaints.Request.ListQuery(limit: limit, page: page, address: address, term: term))
    }

    public func create(_ request: [Mailgun.Complaint]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.complaints.create(domainName: self.domainName, request) }

    public func clear() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.complaints.clear(domainName: self.domainName) }
}
