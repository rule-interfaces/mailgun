public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginateMailingListResponse: Hashable, Sendable, JSON.Coded {
        public var paging: Mailgun.PaginateMailingListResponse.Paging?
        public var items: [Mailgun.MailingListResponse]?

        public init(paging: Mailgun.PaginateMailingListResponse.Paging? = nil, items: [Mailgun.MailingListResponse]? = nil) {
            self.paging = paging
            self.items = items
        }
    }
}

extension Mailgun.PaginateMailingListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var first: String?
        public var next: String?
        public var previous: String?
        public var last: String?

        public init(first: String? = nil, next: String? = nil, previous: String? = nil, last: String? = nil) {
            self.first = first
            self.next = next
            self.previous = previous
            self.last = last
        }
    }
}
