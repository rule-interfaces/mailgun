public import Cardinal
import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Mailgun.Suppressions {
    @Form
    @Coded(nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var limit: Cardinal?
        public var page: Mailgun.Suppressions.Pivot?
        public var address: Email.Address?
        public var term: String?

        public init(limit: Cardinal? = nil, page: Mailgun.Suppressions.Pivot? = nil, address: Email.Address? = nil, term: String? = nil) {
            self.limit = limit
            self.page = page
            self.address = address
            self.term = term
        }
    }
}
