public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalSettingsDisabledChannel: Hashable, Sendable, JSON.Coded {
        public var disabledAt: String
        public var reason: String

        public init(disabledAt: String, reason: String) {
            self.disabledAt = disabledAt
            self.reason = reason
        }
    }
}
