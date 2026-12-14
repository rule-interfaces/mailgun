public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded
    @frozen public struct Page<Item: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
        public var items: [Item]
        public var paging: Mailgun.Paging

        public init(items: [Item], paging: Mailgun.Paging) {
            self.items = items
            self.paging = paging
        }
    }
}
