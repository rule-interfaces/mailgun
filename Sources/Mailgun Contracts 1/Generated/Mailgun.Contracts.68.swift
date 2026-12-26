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

extension MailgunContracts1.V3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts1.V3.Lists.Pages.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.PaginateMailingListResponse
        }
    }
}

extension MailgunContracts1.V3.Lists.Pages: HTTP.Interface {}

extension MailgunContracts1.V3.Lists.Pages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/lists/pages"
        HTTP.Query.form(MailgunContracts1.V3.Lists.Pages.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Lists.Pages {
    public enum Request {}
}

extension MailgunContracts1.V3.Lists.Pages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}
