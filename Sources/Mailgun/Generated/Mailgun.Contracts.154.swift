import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Dkim {
    public struct Keys: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Dkim {
    public var keys: Mailgun.Path.V1.Dkim.Keys { .init(contract: contract) }
}

extension Mailgun.Path.V1.Dkim.Keys {
    public func get(page: String, limit: Int64, signingDomain: String? = nil, selector: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiDomainKeyListResponse {
        try await self.contract.v1.dkim.keys.get(MailgunContracts2.V1.Dkim.Keys.Request.Get(page: page, limit: limit, signingDomain: signingDomain, selector: selector))
    }

    public func create(signingDomain: String, selector: String, bits: Int64? = nil, pem: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiDomainKeyResponse {
        try await self.contract.v1.dkim.keys.create(MailgunContracts2.V1.Dkim.Keys.Request.Create(signingDomain: signingDomain, selector: selector, bits: bits, pem: pem))
    }

    public func delete(signingDomain: String, selector: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.dkim.keys.delete(MailgunContracts2.V1.Dkim.Keys.Request.DeleteQuery(signingDomain: signingDomain, selector: selector))
    }
}
