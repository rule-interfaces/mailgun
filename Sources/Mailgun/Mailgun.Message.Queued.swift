import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun.Message {
    @Coded
    @frozen public struct Queued: JSON.Coded, Hashable, Sendable {
        public var id: Mailgun.Message.ID
        public var message: String

        public init(id: Mailgun.Message.ID, message: String) {
            self.id = id
            self.message = message
        }
    }
}
