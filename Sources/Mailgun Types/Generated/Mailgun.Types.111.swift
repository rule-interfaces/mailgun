public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusKeysCreateKeyResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var key: Mailgun.GithubComMailgunCerberusKeysKeyInfoSecretResp

        public init(message: String, key: Mailgun.GithubComMailgunCerberusKeysKeyInfoSecretResp) {
            self.message = message
            self.key = key
        }
    }
}
