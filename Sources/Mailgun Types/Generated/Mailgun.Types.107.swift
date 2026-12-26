public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalApiSlackChannel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var isArchived: Bool

        public init(id: String, name: String, isArchived: Bool) {
            self.id = id
            self.name = name
            self.isArchived = isArchived
        }
    }
}
