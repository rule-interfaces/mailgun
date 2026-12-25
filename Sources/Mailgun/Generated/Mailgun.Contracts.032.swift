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

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicPools: DynamicPools.Interface, Sendable {
        public protocol Interface {
            var all: Mailgun.API.V3.DynamicPools.All { get }
            func get() async throws(Mailgun.Failure) -> [String: JSON]
            func update(poolName: String, ip: String) async throws(Mailgun.Failure) -> String
            func update(poolName: String, _ request: Mailgun.API.V3.DynamicPools.Request.UpdatePoolNameRequest) async throws(Mailgun.Failure) -> String
        }
    }
}

extension Mailgun.API.V3.DynamicPools: HTTP.Interface {}

extension Mailgun.API.V3.DynamicPools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/dynamic_pools"
    }
}

extension Mailgun.API.V3.DynamicPools.UpdatePoolNameIp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/dynamic_pools"
        \.poolName
        \.ip
    }
}

extension Mailgun.API.V3.DynamicPools.UpdatePoolNameRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/dynamic_pools"
        \.poolName
        HTTP.Body.multipart(Mailgun.API.V3.DynamicPools.Request.UpdatePoolNameRequest.self)
    }
}

extension Mailgun.API.V3.DynamicPools {
    public enum Request {}
}

extension Mailgun.API.V3.DynamicPools.Request {
    public struct UpdatePoolNameRequest: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var addIp: String
        public var removeIp: String

        public init(addIp: String, removeIp: String) {
            self.addIp = addIp
            self.removeIp = removeIp
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(addIp: values.addIp, removeIp: values.removeIp)
        }

        public var values: Values { .init(addIp: addIp, removeIp: removeIp) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var addIp: String
            public var removeIp: String

            public init(addIp: String, removeIp: String) {
                self.addIp = addIp
                self.removeIp = removeIp
            }
        }
    }
}
