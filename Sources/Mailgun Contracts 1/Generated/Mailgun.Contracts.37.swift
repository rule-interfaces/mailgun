public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.IpPools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func get(poolId: String, _ query: MailgunContracts1.V3.IpPools.Domains.Request.GetQuery) async throws(Mailgun.Failure) -> String
        }
    }
}

extension MailgunContracts1.V3.IpPools.Domains: HTTP.Interface {}

extension MailgunContracts1.V3.IpPools.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ip_pools"
        \.poolId
        "domains"
        HTTP.Query.form(MailgunContracts1.V3.IpPools.Domains.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.IpPools.Domains {
    public enum Request {}
}

extension MailgunContracts1.V3.IpPools.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?
        public var search: String?
        public var sortBy: String?
        public var sortOrder: String?

        public init(limit: Int64? = nil, page: String? = nil, search: String? = nil, sortBy: String? = nil, sortOrder: String? = nil) {
            self.limit = limit
            self.page = page
            self.search = search
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}
