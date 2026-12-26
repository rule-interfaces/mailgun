public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTagsApiPkgApiModelPagination: Hashable, Sendable, JSON.Coded {
        public var sort: String?
        public var skip: Int64?
        public var limit: Int64?
        public var total: Int64?
        public var includeTotal: Bool?

        public init(sort: String? = nil, skip: Int64? = nil, limit: Int64? = nil, total: Int64? = nil, includeTotal: Bool? = nil) {
            self.sort = sort
            self.skip = skip
            self.limit = limit
            self.total = total
            self.includeTotal = includeTotal
        }
    }
}
