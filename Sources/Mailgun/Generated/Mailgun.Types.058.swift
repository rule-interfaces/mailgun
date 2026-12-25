public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiTemplateCopyResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var failedCopies: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest]
        public var error: String?

        public init(message: String, failedCopies: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest], error: String? = nil) {
            self.message = message
            self.failedCopies = failedCopies
            self.error = error
        }
    }
}
