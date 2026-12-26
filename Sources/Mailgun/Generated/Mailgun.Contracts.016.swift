import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.Item {
    public struct Spec: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let spec: String
    }
}

extension Mailgun.Path.V3.Domains.Item {
    public func spec(_ spec: String) -> Mailgun.Path.V3.Domains.Item.Spec { .init(contract: contract, domainName: domainName, spec: spec) }
}

extension Mailgun.Path.V3.Domains.Item.Spec {
    public func replace(password: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsCreateCredsResp {
        try await self.contract.v3.domains.credentials.replace(domainName: self.domainName, spec: self.spec, MailgunContracts1.V3.Domains.Credentials.Request.Replace(password: password))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsDeleteCredsResp {
        try await self.contract.v3.domains.credentials.delete(domainName: self.domainName, spec: self.spec)
    }
}
