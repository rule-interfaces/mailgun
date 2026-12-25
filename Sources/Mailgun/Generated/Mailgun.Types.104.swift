public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalApiResetWebhooksSigningKeyResp: Hashable, Sendable, JSON.Coded {
        public var signingKey: String

        public init(signingKey: String) {
            self.signingKey = signingKey
        }
    }
}
