public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BouncePage: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.Bounce]
        public var paging: Mailgun.Paging

        public init(items: [Mailgun.Bounce], paging: Mailgun.Paging) {
            self.items = items
            self.paging = paging
        }
    }
}
