public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsClientGolangDisabled: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var note: String
        public var permanently: Bool
        public var reason: String
        public var until: String?

        public init(code: String, note: String, permanently: Bool, reason: String, until: String? = nil) {
            self.code = code
            self.note = note
            self.permanently = permanently
            self.reason = reason
            self.until = until
        }
    }
}
