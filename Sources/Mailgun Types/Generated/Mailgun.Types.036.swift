public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Removal: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var address: String?

        public init(message: String, address: String? = nil) {
            self.message = message
            self.address = address
        }
    }
}
