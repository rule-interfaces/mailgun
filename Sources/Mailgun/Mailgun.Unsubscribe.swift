import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded
    @frozen public struct Unsubscribe: JSON.Coded, Hashable, Sendable {
        public var address: Email.Address
        @Absent([Mailgun.Tag.all])
        public var tags: [Mailgun.Tag]

        public init(address: Email.Address, tags: [Mailgun.Tag] = [.all]) {
            self.address = address
            self.tags = tags
        }
    }
}
