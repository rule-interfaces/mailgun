public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Mailgun.API.V3.IpPools {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func get(poolId: String, _ query: Mailgun.API.V3.IpPools.Domains.Request.GetQuery) async throws(Mailgun.Failure) -> String
        }
    }
}

extension Mailgun.API.V3.IpPools.Domains: HTTP.Interface {}

extension Mailgun.API.V3.IpPools.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ip_pools"
        \.poolId
        "domains"
        HTTP.Query.form(Mailgun.API.V3.IpPools.Domains.Request.GetQuery.self)
    }
}

extension Mailgun.API.V3.IpPools.Domains {
    public enum Request {}
}

extension Mailgun.API.V3.IpPools.Domains.Request {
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
