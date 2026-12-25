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

extension Mailgun.API.V3.IpPools {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delegate: Delegate.Interface, Sendable {
        public protocol Interface {
            func replace(poolId: String, _ request: Mailgun.API.V3.IpPools.Delegate.Request.Replace) async throws(Mailgun.Failure) -> String
            func delete(poolId: String, _ request: Mailgun.API.V3.IpPools.Delegate.Request.Delete) async throws(Mailgun.Failure) -> String
        }
    }
}

extension Mailgun.API.V3.IpPools.Delegate: HTTP.Interface {}

extension Mailgun.API.V3.IpPools.Delegate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/ip_pools"
        \.poolId
        "delegate"
        HTTP.Body.multipart(Mailgun.API.V3.IpPools.Delegate.Request.Replace.self)
    }
}

extension Mailgun.API.V3.IpPools.Delegate.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ip_pools"
        \.poolId
        "delegate"
        HTTP.Body.multipart(Mailgun.API.V3.IpPools.Delegate.Request.Delete.self)
    }
}

extension Mailgun.API.V3.IpPools.Delegate {
    public enum Request {}
}

extension Mailgun.API.V3.IpPools.Delegate.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var subaccountId: String

        public init(subaccountId: String) {
            self.subaccountId = subaccountId
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(subaccountId: values.subaccountId)
        }

        public var values: Values { .init(subaccountId: subaccountId) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var subaccountId: String

            public init(subaccountId: String) {
                self.subaccountId = subaccountId
            }
        }
    }
}

extension Mailgun.API.V3.IpPools.Delegate.Request {
    public struct Delete: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var subaccountId: String

        public init(subaccountId: String) {
            self.subaccountId = subaccountId
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(subaccountId: values.subaccountId)
        }

        public var values: Values { .init(subaccountId: subaccountId) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var subaccountId: String

            public init(subaccountId: String) {
                self.subaccountId = subaccountId
            }
        }
    }
}
