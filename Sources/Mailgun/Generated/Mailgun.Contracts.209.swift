import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts {
    public struct Features: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts {
    public var features: Mailgun.Path.V5.Accounts.Features { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts.Features {
    public func replace(
        webhooksRedactPii: String? = nil,
        aiInsights: String? = nil,
        spamContentCheckAiAnalysis: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
        try await self.contract.v5.accounts.features.replace(
            MailgunContracts2.V5.Accounts.Features.Request.Replace(webhooksRedactPii: webhooksRedactPii, aiInsights: aiInsights, spamContentCheckAiAnalysis: spamContentCheckAiAnalysis)
        )
    }
}
