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

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pool: Pool.Interface, Sendable {
        public protocol Interface {
            func delete(name: String, ip: String, _ query: MailgunContracts1.V3.Domains.Pool.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Domains.Pool: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Pool.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/domains"
        \.name
        "pool"
        \.ip
        HTTP.Query.form(MailgunContracts1.V3.Domains.Pool.Request.DeleteQuery.self)
    }
}

extension MailgunContracts1.V3.Domains.Pool {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.Pool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var ip: String?
        public var poolId: String?

        public init(ip: String? = nil, poolId: String? = nil) {
            self.ip = ip
            self.poolId = poolId
        }
    }
}
