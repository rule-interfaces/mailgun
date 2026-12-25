public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMemberResponse: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var name: String?
        public var vars: JSON?
        public var subscribed: Bool?

        public init(address: String? = nil, name: String? = nil, vars: JSON? = nil, subscribed: Bool? = nil) {
            self.address = address
            self.name = name
            self.vars = vars
            self.subscribed = subscribed
        }
    }
}
