import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Domains {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V4.Domains {
    public func callAsFunction(_ name: String) -> Mailgun.Path.V4.Domains.Item { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V4.Domains.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiFindDomainByNameResp { try await self.contract.v4.domains.get(name: self.name) }

    public func replace(
        archiveTo: String? = nil,
        mailfromHost: String? = nil,
        messageTtl: Int64? = nil,
        requireTls: Bool? = nil,
        skipVerification: Bool? = nil,
        smtpPassword: String? = nil,
        spamAction: String? = nil,
        useAutomaticSenderSecurity: Bool? = nil,
        webhooksRedactPii: Bool? = nil,
        webScheme: String? = nil,
        webPrefix: String? = nil,
        wildcard: Bool? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainResp {
        try await self.contract.v4.domains.replace(
            name: self.name,
            MailgunContracts2.V4.Domains.Request.Replace(
                archiveTo: archiveTo,
                mailfromHost: mailfromHost,
                messageTtl: messageTtl,
                requireTls: requireTls,
                skipVerification: skipVerification,
                smtpPassword: smtpPassword,
                spamAction: spamAction,
                useAutomaticSenderSecurity: useAutomaticSenderSecurity,
                webhooksRedactPii: webhooksRedactPii,
                webScheme: webScheme,
                webPrefix: webPrefix,
                wildcard: wildcard
            )
        )
    }
}
