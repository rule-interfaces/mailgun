import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Whitelists: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item {
    public var whitelists: Mailgun.Path.V3.Item.Whitelists { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Whitelists {
    public func get(address: String, term: String, limit: Int64? = nil, page: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiGetWhitelistPaginationResponse {
        try await self.contract.v3.whitelists.get(domainName: self.domainName, MailgunContracts1.V3.Whitelists.Request.GetDomainNameQuery(address: address, term: term, limit: limit, page: page))
    }

    public func create(address: String, domain: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiInsertWhitelistRecordResponse {
        try await self.contract.v3.whitelists.create(domainName: self.domainName, MailgunContracts1.V3.Whitelists.Request.Create(address: address, domain: domain))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.whitelists.delete(domainName: self.domainName) }
}
