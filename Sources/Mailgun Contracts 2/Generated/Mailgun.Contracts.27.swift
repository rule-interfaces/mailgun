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

extension MailgunContracts2.V1.DynamicPools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var preview: MailgunContracts2.V1.DynamicPools.Domains.Preview { get }
            var history: MailgunContracts2.V1.DynamicPools.Domains.History { get }
            var override: MailgunContracts2.V1.DynamicPools.Domains.Override { get }
            func get(_ query: MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchApiDomainListResponse
        }
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains: HTTP.Interface {}

extension MailgunContracts2.V1.DynamicPools.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dynamic_pools/domains"
        HTTP.Query.form(MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.self)
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains {
    public enum Request {}
}

extension MailgunContracts2.V1.DynamicPools.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var account: String?
        public var pool: String?
        public var sortBy: MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortBy?
        public var sortOrder: MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortOrder?

        public init(
            limit: Int64? = nil,
            account: String? = nil,
            pool: String? = nil,
            sortBy: MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortBy? = nil,
            sortOrder: MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortOrder? = nil
        ) {
            self.limit = limit
            self.account = account
            self.pool = pool
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortOrder {
    public var description: String { rawValue }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bounceRate = "bounce_rate"
        case complaintRate = "complaint_rate"
        case name
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}
