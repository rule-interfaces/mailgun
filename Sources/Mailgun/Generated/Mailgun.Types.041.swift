public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplaintPage: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.Complaint]
        public var paging: Mailgun.Paging

        public init(items: [Mailgun.Complaint], paging: Mailgun.Paging) {
            self.items = items
            self.paging = paging
        }
    }
}
