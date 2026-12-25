public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelPagingResponse: Hashable, Sendable, JSON.Coded {
        public var previous: String?
        public var next: String?
        public var first: String?
        public var last: String?
        public var total: Int64?

        public init(previous: String? = nil, next: String? = nil, first: String? = nil, last: String? = nil, total: Int64? = nil) {
            self.previous = previous
            self.next = next
            self.first = first
            self.last = last
            self.total = total
        }
    }
}
