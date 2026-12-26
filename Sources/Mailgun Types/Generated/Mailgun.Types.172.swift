public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunUsersApiUserAuthResponse: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var priorMethod: String?
        public var priorDetails: JSON?

        public init(method: String, priorMethod: String? = nil, priorDetails: JSON? = nil) {
            self.method = method
            self.priorMethod = priorMethod
            self.priorDetails = priorDetails
        }
    }
}
