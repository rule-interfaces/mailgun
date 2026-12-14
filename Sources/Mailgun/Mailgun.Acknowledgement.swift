import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Acknowledgement: JSON.Coded, Hashable, Sendable {
        public var message: String
        public var address: Email.Address?

        public init(message: String, address: Email.Address? = nil) {
            self.message = message
            self.address = address
        }
    }
}
