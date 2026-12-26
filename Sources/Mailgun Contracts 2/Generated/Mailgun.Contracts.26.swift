public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.DynamicPools.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Override: Override.Interface, Sendable {
        public protocol Interface {
            func replace(name: String, _ request: MailgunContracts2.V1.DynamicPools.Domains.Override.Request.Replace) async throws(Mailgun.Failure) -> [String: JSON]
            func delete(name: String) async throws(Mailgun.Failure) -> [String: JSON]
        }
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Override: HTTP.Interface {}

extension MailgunContracts2.V1.DynamicPools.Domains.Override.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/dynamic_pools/domains"
        \.name
        "override"
        HTTP.Body.multipart(MailgunContracts2.V1.DynamicPools.Domains.Override.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Override.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dynamic_pools/domains"
        \.name
        "override"
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Override {
    public enum Request {}
}

extension MailgunContracts2.V1.DynamicPools.Domains.Override.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var pool: String

        public init(pool: String) {
            self.pool = pool
        }
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Override.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(pool: values.pool)
    }

    public var values: Values { .init(pool: pool) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Override.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var pool: String

        public init(pool: String) {
            self.pool = pool
        }
    }
}
