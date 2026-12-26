import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4 {
    public struct Domains: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V4 {
    public var domains: Mailgun.Path.V4.Domains { .init(contract: contract) }
}

extension Mailgun.Path.V4.Domains {
    public func list(
        limit: Int64? = nil,
        skip: Int64? = nil,
        state: String? = nil,
        sort: String? = nil,
        authority: String? = nil,
        search: String? = nil,
        includeSubaccounts: Bool? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiListDomainResponse {
        try await self.contract.v4.domains.list(
            MailgunContracts2.V4.Domains.Request.ListQuery(limit: limit, skip: skip, state: state, sort: sort, authority: authority, search: search, includeSubaccounts: includeSubaccounts)
        )
    }

    public func create(
        name: String,
        archiveTo: String? = nil,
        dkimHostName: String? = nil,
        dkimKeySize: String? = nil,
        dkimSelector: String? = nil,
        encryptIncomingMessage: Bool? = nil,
        forceDkimAuthority: Bool? = nil,
        forceRootDkimHost: Bool? = nil,
        wildcard: Bool? = nil,
        poolId: String? = nil,
        ips: String? = nil,
        requireTls: Bool? = nil,
        skipVerification: Bool? = nil,
        spamAction: String? = nil,
        smtpPassword: String? = nil,
        useAutomaticSenderSecurity: Bool? = nil,
        webhooksRedactPii: Bool? = nil,
        webPrefix: String? = nil,
        webScheme: String? = nil,
        messageTtl: Int64? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainResp {
        try await self.contract.v4.domains.create(
            MailgunContracts2.V4.Domains.Request.Create(
                name: name,
                archiveTo: archiveTo,
                dkimHostName: dkimHostName,
                dkimKeySize: dkimKeySize,
                dkimSelector: dkimSelector,
                encryptIncomingMessage: encryptIncomingMessage,
                forceDkimAuthority: forceDkimAuthority,
                forceRootDkimHost: forceRootDkimHost,
                wildcard: wildcard,
                poolId: poolId,
                ips: ips,
                requireTls: requireTls,
                skipVerification: skipVerification,
                spamAction: spamAction,
                smtpPassword: smtpPassword,
                useAutomaticSenderSecurity: useAutomaticSenderSecurity,
                webhooksRedactPii: webhooksRedactPii,
                webPrefix: webPrefix,
                webScheme: webScheme,
                messageTtl: messageTtl
            )
        )
    }
}
