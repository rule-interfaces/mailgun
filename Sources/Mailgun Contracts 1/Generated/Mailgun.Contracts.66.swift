public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Lists.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            func get(listAddress: String, _ query: MailgunContracts1.V3.Lists.Members.Pages.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.PaginateListMemberResponse
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Pages: HTTP.Interface {}

extension MailgunContracts1.V3.Lists.Members.Pages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/lists"
        \.listAddress
        "members/pages"
        HTTP.Query.form(MailgunContracts1.V3.Lists.Members.Pages.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Lists.Members.Pages {
    public enum Request {}
}

extension MailgunContracts1.V3.Lists.Members.Pages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var subscribed: Bool?
        public var limit: Int64?
        public var address: String?
        public var page: String?

        public init(subscribed: Bool? = nil, limit: Int64? = nil, address: String? = nil, page: String? = nil) {
            self.subscribed = subscribed
            self.limit = limit
            self.address = address
            self.page = page
        }
    }
}
