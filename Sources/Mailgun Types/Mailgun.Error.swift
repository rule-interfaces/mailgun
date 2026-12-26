public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
