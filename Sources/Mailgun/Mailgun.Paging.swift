public import IETF_RFC_3986
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Paging: JSON.Coded, Hashable, Sendable {
        public var first: IETF.RFC.`3986`.URI?
        public var last: IETF.RFC.`3986`.URI?
        public var next: IETF.RFC.`3986`.URI?
        public var previous: IETF.RFC.`3986`.URI?

        public init(
            first: IETF.RFC.`3986`.URI? = nil,
            last: IETF.RFC.`3986`.URI? = nil,
            next: IETF.RFC.`3986`.URI? = nil,
            previous: IETF.RFC.`3986`.URI? = nil
        ) {
            self.first = first
            self.last = last
            self.next = next
            self.previous = previous
        }
    }
}
