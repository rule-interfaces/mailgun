public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiGetPageResponse: Hashable, Sendable, JSON.Coded {
        public var paging: Mailgun.GithubComMailgunTempleHttpapiGetPageResponse.Paging
        public var items: [Mailgun.GithubComMailgunTempleModelTemplate]?

        public init(paging: Mailgun.GithubComMailgunTempleHttpapiGetPageResponse.Paging, items: [Mailgun.GithubComMailgunTempleModelTemplate]? = nil) {
            self.paging = paging
            self.items = items
        }
    }
}

extension Mailgun.GithubComMailgunTempleHttpapiGetPageResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var previous: String?
        public var first: String?
        public var next: String?
        public var last: String?

        public init(previous: String? = nil, first: String? = nil, next: String? = nil, last: String? = nil) {
            self.previous = previous
            self.first = first
            self.next = next
            self.last = last
        }
    }
}
