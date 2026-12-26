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
    public struct Bounces: Bounces.Interface, Sendable {
        public protocol Interface {
            var `import`: MailgunContracts1.V3.Bounces.Import { get }
            func get(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Bounce
            func delete(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Removal
            func list(domainName: String, _ query: MailgunContracts1.V3.Bounces.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.BouncePage
            func create(domainName: String, _ request: [Mailgun.Bounce]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func clear(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Bounces: HTTP.Interface {}

extension MailgunContracts1.V3.Bounces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "v3/domains/{}/credentials",
            "v3/domains/{}/sending_queues",
            "v3/domains/{}/tracking",
            "v3/domains/{}/webhooks",
            "v3/ip_pools/{}/domains",
            "v3/ips/{}/domains",
            "v3/lists/{}/members",
            "v3/lists/{}/validate"
        )
        "v3"
        \.domainName
        "bounces"
        \.address
    }
}

extension MailgunContracts1.V3.Bounces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}/credentials", "v3/domains/{}/dynamic_pools", "v3/ip_pools/{}/delegate", "v3/ips/{}/domains", "v3/lists/{}/validate")
        "v3"
        \.domainName
        "bounces"
        \.address
    }
}

extension MailgunContracts1.V3.Bounces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/ips/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "bounces"
        HTTP.Query.form(MailgunContracts1.V3.Bounces.Request.ListQuery.self)
    }
}

extension MailgunContracts1.V3.Bounces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/ip_warmups/{}")
        "v3"
        \.domainName
        "bounces"
        HTTP.Body.json([Mailgun.Bounce].self)
    }
}

extension MailgunContracts1.V3.Bounces.Clear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}", "v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "bounces"
    }
}

extension MailgunContracts1.V3.Bounces {
    public enum Request {}
}

extension MailgunContracts1.V3.Bounces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?
        public var term: String?

        public init(limit: Int64? = nil, page: String? = nil, term: String? = nil) {
            self.limit = limit
            self.page = page
            self.term = term
        }
    }
}
