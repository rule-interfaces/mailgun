public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiStartSagaResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var referenceId: String

        public init(message: String, referenceId: String) {
            self.message = message
            self.referenceId = referenceId
        }
    }
}
