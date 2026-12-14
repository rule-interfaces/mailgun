import Coder_Macros
public import IETF_RFC_5322
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Complaint: JSON.Coded, Hashable, Sendable {
        public var address: Email.Address
        @Named("created_at")
        public var created: IETF.RFC.`5322`.DateTime?

        public init(address: Email.Address, created: IETF.RFC.`5322`.DateTime? = nil) {
            self.address = address
            self.created = created
        }
    }
}
