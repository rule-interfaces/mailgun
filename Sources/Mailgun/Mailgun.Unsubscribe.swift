import Coder_Macros
public import IETF_RFC_5322
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Unsubscribe: JSON.Coded, Hashable, Sendable {
        public var address: Email.Address
        @Absent([Mailgun.Tag.all])
        public var tags: [Mailgun.Tag]
        @Named("created_at")
        public var created: IETF.RFC.`5322`.DateTime?

        public init(address: Email.Address, tags: [Mailgun.Tag] = [.all], created: IETF.RFC.`5322`.DateTime? = nil) {
            self.address = address
            self.tags = tags
            self.created = created
        }
    }
}
