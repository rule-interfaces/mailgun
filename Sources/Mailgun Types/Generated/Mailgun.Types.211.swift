public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelRoutes: Hashable, Sendable, JSON.Coded {
        public var actions: String?
        public var description: String?
        public var expression: String?
        public var id: String?
        public var priority: Int32?
        public var match: Mailgun.GithubComMailgunLogsApiPkgApiModelRoutesMatch?

        public init(
            actions: String? = nil,
            description: String? = nil,
            expression: String? = nil,
            id: String? = nil,
            priority: Int32? = nil,
            match: Mailgun.GithubComMailgunLogsApiPkgApiModelRoutesMatch? = nil
        ) {
            self.actions = actions
            self.description = description
            self.expression = expression
            self.id = id
            self.priority = priority
            self.match = match
        }
    }
}
