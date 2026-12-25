public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalSettingsSlack: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var teamId: String?
        public var teamName: String?
        public var scope: String?

        public init(token: String, teamId: String? = nil, teamName: String? = nil, scope: String? = nil) {
            self.token = token
            self.teamId = teamId
            self.teamName = teamName
            self.scope = scope
        }
    }
}
