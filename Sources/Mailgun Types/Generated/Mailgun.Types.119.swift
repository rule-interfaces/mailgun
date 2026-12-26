public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAccountsApiRecipientResponse: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var activated: Bool?

        public init(email: String? = nil, activated: Bool? = nil) {
            self.email = email
            self.activated = activated
        }
    }
}
