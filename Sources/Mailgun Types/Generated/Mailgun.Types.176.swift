public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBounceClassificationInternalApiPaginationResp: Hashable, Sendable, JSON.Coded {
        public var sort: String
        public var skip: Int64
        public var limit: Int64
        public var total: Int64

        public init(sort: String, skip: Int64, limit: Int64, total: Int64) {
            self.sort = sort
            self.skip = skip
            self.limit = limit
            self.total = total
        }
    }
}
