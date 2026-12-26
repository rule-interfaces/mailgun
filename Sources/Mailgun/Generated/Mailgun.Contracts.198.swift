public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Keys: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var keys: Mailgun.Path.V1.Keys { .init(contract: contract) }
}

extension Mailgun.Path.V1.Keys {
    public func list(domainName: String? = nil, kind: MailgunContracts2.V1.Keys.Request.ListQuery.Kind? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysKeysResp {
        try await self.contract.v1.keys.list(MailgunContracts2.V1.Keys.Request.ListQuery(domainName: domainName, kind: kind))
    }

    public func create(
        role: MailgunContracts2.V1.Keys.Request.Create.Values.Role,
        domainName: String? = nil,
        kind: MailgunContracts2.V1.Keys.Request.Create.Values.Kind? = nil,
        description: String? = nil,
        expiration: Int64? = nil,
        userId: String? = nil,
        userName: String? = nil,
        email: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysCreateKeyResp {
        try await self.contract.v1.keys.create(
            MailgunContracts2.V1.Keys.Request.Create(role: role, domainName: domainName, kind: kind, description: description, expiration: expiration, userId: userId, userName: userName, email: email)
        )
    }
}
