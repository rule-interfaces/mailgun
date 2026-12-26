public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelPagination: Hashable, Sendable, JSON.Coded {
        public var sort: String?
        public var token: String?
        public var limit: Int32?

        public init(sort: String? = nil, token: String? = nil, limit: Int32? = nil) {
            self.sort = sort
            self.token = token
            self.limit = limit
        }
    }
}
