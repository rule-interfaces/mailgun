public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: MailgunContracts1.V3.Tags.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiTagListResponse
        }
    }
}

extension MailgunContracts1.V3.Tags: HTTP.Interface {}

extension MailgunContracts1.V3.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/ips/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domain
        "tags"
        HTTP.Query.form(MailgunContracts1.V3.Tags.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Tags {
    public enum Request {}
}

extension MailgunContracts1.V3.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: String?
        public var limit: Int64?
        public var tag: String?
        public var prefix: String?

        public init(page: String? = nil, limit: Int64? = nil, tag: String? = nil, prefix: String? = nil) {
            self.page = page
            self.limit = limit
            self.tag = tag
            self.prefix = prefix
        }
    }
}
