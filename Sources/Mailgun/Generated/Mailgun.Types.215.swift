public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelRoutesMatch: Hashable, Sendable, JSON.Coded {
        public var recipient: String?

        public init(recipient: String? = nil) {
            self.recipient = recipient
        }
    }
}
