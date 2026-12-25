public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTagsApiPkgApiModelTagLimitCountResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var count: Int64
        public var limitReached: Bool

        public init(limit: Int64, count: Int64, limitReached: Bool) {
            self.limit = limit
            self.count = count
            self.limitReached = limitReached
        }
    }
}
