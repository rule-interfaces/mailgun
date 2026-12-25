public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V1.DynamicPools {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var preview: Mailgun.API.V1.DynamicPools.Domains.Preview { get }
            var history: Mailgun.API.V1.DynamicPools.Domains.History { get }
            var override: Mailgun.API.V1.DynamicPools.Domains.Override { get }
            func get(_ query: Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchApiDomainListResponse
        }
    }
}

extension Mailgun.API.V1.DynamicPools.Domains: HTTP.Interface {}

extension Mailgun.API.V1.DynamicPools.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dynamic_pools/domains"
        HTTP.Query.form(Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery.self)
    }
}

extension Mailgun.API.V1.DynamicPools.Domains {
    public enum Request {}
}

extension Mailgun.API.V1.DynamicPools.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var account: String?
        public var pool: String?
        public var sortBy: Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery.SortBy?
        public var sortOrder: Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery.SortOrder?

        public init(
            limit: Int64? = nil,
            account: String? = nil,
            pool: String? = nil,
            sortBy: Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery.SortBy? = nil,
            sortOrder: Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery.SortOrder? = nil
        ) {
            self.limit = limit
            self.account = account
            self.pool = pool
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded {
        case bounceRate = "bounce_rate"
        case complaintRate = "complaint_rate"
        case name
    }
}

extension Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
