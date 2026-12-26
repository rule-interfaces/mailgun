public import Form
public import Form_Macros

extension Mailgun {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMemberRequestForm: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var address: String?
        public var subscribed: Bool?
        public var vars: [String: String]?

        public init(name: String? = nil, address: String? = nil, subscribed: Bool? = nil, vars: [String: String]? = nil) {
            self.name = name
            self.address = address
            self.subscribed = subscribed
            self.vars = vars
        }
    }
}
