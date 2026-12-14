import Coder_Macros
public import IETF_RFC_5322
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Bounce: JSON.Coded, Hashable, Sendable {
        public var address: Email.Address
        public var code: Mailgun.Bounce.Code?
        public var error: String?
        @Named("created_at")
        public var created: IETF.RFC.`5322`.DateTime?

        public init(address: Email.Address, code: Mailgun.Bounce.Code? = nil, error: String? = nil, created: IETF.RFC.`5322`.DateTime? = nil) {
            self.address = address
            self.code = code
            self.error = error
            self.created = created
        }
    }
}
