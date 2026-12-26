public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTerminatorHttpapiGenerateResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var location: String

        public init(message: String, location: String) {
            self.message = message
            self.location = location
        }
    }
}
