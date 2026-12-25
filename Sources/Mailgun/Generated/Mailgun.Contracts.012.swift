public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Domains.DynamicPools {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignable: Assignable.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Mailgun.API.V3.Domains.DynamicPools.Assignable.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Domains.DynamicPools.Assignable: HTTP.Interface {}

extension Mailgun.API.V3.Domains.DynamicPools.Assignable.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains/dynamic_pools/assignable"
        HTTP.Query.form(Mailgun.API.V3.Domains.DynamicPools.Assignable.Request.GetQuery.self)
    }
}

extension Mailgun.API.V3.Domains.DynamicPools.Assignable {
    public enum Request {}
}

extension Mailgun.API.V3.Domains.DynamicPools.Assignable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var subaccountId: String?
        public var domain: String?

        public init(subaccountId: String? = nil, domain: String? = nil) {
            self.subaccountId = subaccountId
            self.domain = domain
        }
    }
}
