public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTerminatorHttpapiStatusResponse: Hashable, Sendable, JSON.Coded {
        public var status: JSON
        public var error: String?
        public var certificate: String?

        public init(status: JSON, error: String? = nil, certificate: String? = nil) {
            self.status = status
            self.error = error
            self.certificate = certificate
        }
    }
}
