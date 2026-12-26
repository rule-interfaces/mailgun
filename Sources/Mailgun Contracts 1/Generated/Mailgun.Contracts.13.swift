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
    public struct DynamicPools: DynamicPools.Interface, Sendable {
        public protocol Interface {
            var assignable: MailgunContracts1.V3.Domains.DynamicPools.Assignable { get }
            func create(name: String, _ query: MailgunContracts1.V3.Domains.DynamicPools.Request.CreateQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(name: String, _ query: MailgunContracts1.V3.Domains.DynamicPools.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Domains.DynamicPools: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.DynamicPools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/domains"
        \.name
        "dynamic_pools"
        HTTP.Query.form(MailgunContracts1.V3.Domains.DynamicPools.Request.CreateQuery.self)
    }
}

extension MailgunContracts1.V3.Domains.DynamicPools.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/domains"
        \.name
        "dynamic_pools"
        HTTP.Query.form(MailgunContracts1.V3.Domains.DynamicPools.Request.DeleteQuery.self)
    }
}

extension MailgunContracts1.V3.Domains.DynamicPools {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.DynamicPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var replacementIp: String

        public init(replacementIp: String) {
            self.replacementIp = replacementIp
        }
    }
}

extension MailgunContracts1.V3.Domains.DynamicPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var replacementIp: String
        public var replacementPoolId: String

        public init(replacementIp: String, replacementPoolId: String) {
            self.replacementIp = replacementIp
            self.replacementPoolId = replacementPoolId
        }
    }
}
