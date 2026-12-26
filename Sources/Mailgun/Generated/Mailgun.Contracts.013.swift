import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.Item {
    public struct Credentials: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Domains.Item {
    public var credentials: Mailgun.Path.V3.Domains.Item.Credentials { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Domains.Item.Credentials {
    public func list(skip: Int64? = nil, limit: Int64? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsListCredsResp {
        try await self.contract.v3.domains.credentials.list(domainName: self.domainName, MailgunContracts1.V3.Domains.Credentials.Request.ListQuery(skip: skip, limit: limit))
    }

    public func create(
        login: String,
        mailbox: String? = nil,
        system: Bool? = nil,
        password: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsCreateCredsResp {
        try await self.contract.v3.domains.credentials.create(
            domainName: self.domainName,
            MailgunContracts1.V3.Domains.Credentials.Request.Create(login: login, mailbox: mailbox, system: system, password: password)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsDeleteDomainCredsResp {
        try await self.contract.v3.domains.credentials.delete(domainName: self.domainName)
    }
}
