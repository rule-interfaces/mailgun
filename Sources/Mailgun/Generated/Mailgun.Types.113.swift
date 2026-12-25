public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAccountsApiGenericSuccess: Hashable, Sendable, JSON.Coded {
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
        }
    }
}
