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

extension MailgunContracts1.V3.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(ip: String, _ query: MailgunContracts1.V3.Ips.Domains.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountDomainsResponse
            func create(ip: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse
            func delete(ip: String, _ query: MailgunContracts1.V3.Ips.Domains.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse
        }
    }
}

extension MailgunContracts1.V3.Ips.Domains: HTTP.Interface {}

extension MailgunContracts1.V3.Ips.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/ips/domain/{}")
        "v3/ips"
        \.ip
        "domains"
        HTTP.Query.form(MailgunContracts1.V3.Ips.Domains.Request.ListQuery.self)
    }
}

extension MailgunContracts1.V3.Ips.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips"
        \.ip
        "domains"
    }
}

extension MailgunContracts1.V3.Ips.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ips"
        \.ip
        "domains"
        HTTP.Query.form(MailgunContracts1.V3.Ips.Domains.Request.DeleteQuery.self)
    }
}

extension MailgunContracts1.V3.Ips.Domains {
    public enum Request {}
}

extension MailgunContracts1.V3.Ips.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64
        public var search: String
        public var skip: Int64

        public init(limit: Int64, search: String, skip: Int64) {
            self.limit = limit
            self.search = search
            self.skip = skip
        }
    }
}

extension MailgunContracts1.V3.Ips.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var alternative: String

        public init(alternative: String) {
            self.alternative = alternative
        }
    }
}
