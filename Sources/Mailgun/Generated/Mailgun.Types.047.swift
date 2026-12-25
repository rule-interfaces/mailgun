public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginateListMemberResponse: Hashable, Sendable, JSON.Coded {
        public var paging: Mailgun.PaginateListMemberResponse.Paging?
        public var items: [Mailgun.ListMemberResponse]?

        public init(paging: Mailgun.PaginateListMemberResponse.Paging? = nil, items: [Mailgun.ListMemberResponse]? = nil) {
            self.paging = paging
            self.items = items
        }
    }
}

extension Mailgun.PaginateListMemberResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var first: String?
        public var next: String?
        public var last: String?
        public var previous: String?

        public init(first: String? = nil, next: String? = nil, last: String? = nil, previous: String? = nil) {
            self.first = first
            self.next = next
            self.last = last
            self.previous = previous
        }
    }
}
