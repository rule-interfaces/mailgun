public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpPools: IpPools.Interface, Sendable {
        public protocol Interface {
            var domains: Mailgun.API.V3.IpPools.Domains { get }
            var ips: Mailgun.API.V3.IpPools.Ips { get }
            var delegate: Mailgun.API.V3.IpPools.Delegate { get }
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiIpPoolsListSuccessResponse
            func create(_ request: Mailgun.API.V3.IpPools.Request.Create) async throws(Mailgun.Failure) -> String
            func get(poolId: String) async throws(Mailgun.Failure) -> String
            func update(poolId: String, _ request: Mailgun.API.V3.IpPools.Request.Update) async throws(Mailgun.Failure) -> String
            func delete(poolId: String, _ query: Mailgun.API.V3.IpPools.Request.DeleteQuery) async throws(Mailgun.Failure) -> String
            func ipsJson(poolId: String, _ request: Mailgun.API.V3.IpPools.Request.IpsJson) async throws(Mailgun.Failure) -> String
        }
    }
}

extension Mailgun.API.V3.IpPools: HTTP.Interface {}

extension Mailgun.API.V3.IpPools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ip_pools"
    }
}

extension Mailgun.API.V3.IpPools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ip_pools"
        HTTP.Body.multipart(Mailgun.API.V3.IpPools.Request.Create.self)
    }
}

extension Mailgun.API.V3.IpPools.GetPoolId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ip_pools"
        \.poolId
    }
}

extension Mailgun.API.V3.IpPools.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/ip_pools"
        \.poolId
        HTTP.Body.multipart(Mailgun.API.V3.IpPools.Request.Update.self)
    }
}

extension Mailgun.API.V3.IpPools.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ip_pools"
        \.poolId
        HTTP.Query.form(Mailgun.API.V3.IpPools.Request.DeleteQuery.self)
    }
}

extension Mailgun.API.V3.IpPools.IpsJson: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ip_pools"
        \.poolId
        "ips.json"
        HTTP.Body.json(Mailgun.API.V3.IpPools.Request.IpsJson.self)
    }
}

extension Mailgun.API.V3.IpPools {
    public enum Request {}
}

extension Mailgun.API.V3.IpPools.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var description: String
        public var name: String
        public var ip: String?

        public init(description: String, name: String, ip: String? = nil) {
            self.description = description
            self.name = name
            self.ip = ip
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(description: values.description, name: values.name, ip: values.ip)
        }

        public var values: Values { .init(description: description, name: name, ip: ip) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var description: String
            public var name: String
            public var ip: String?

            public init(description: String, name: String, ip: String? = nil) {
                self.description = description
                self.name = name
                self.ip = ip
            }
        }
    }
}

extension Mailgun.API.V3.IpPools.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var addIp: String?
        public var description: String?
        public var linkDomain: String?
        public var name: String?
        public var removeIp: String?
        public var unlinkDomain: String?

        public init(addIp: String? = nil, description: String? = nil, linkDomain: String? = nil, name: String? = nil, removeIp: String? = nil, unlinkDomain: String? = nil) {
            self.addIp = addIp
            self.description = description
            self.linkDomain = linkDomain
            self.name = name
            self.removeIp = removeIp
            self.unlinkDomain = unlinkDomain
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(addIp: values.addIp, description: values.description, linkDomain: values.linkDomain, name: values.name, removeIp: values.removeIp, unlinkDomain: values.unlinkDomain)
        }

        public var values: Values { .init(addIp: addIp, description: description, linkDomain: linkDomain, name: name, removeIp: removeIp, unlinkDomain: unlinkDomain) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var addIp: String?
            public var description: String?
            public var linkDomain: String?
            public var name: String?
            public var removeIp: String?
            public var unlinkDomain: String?

            public init(addIp: String? = nil, description: String? = nil, linkDomain: String? = nil, name: String? = nil, removeIp: String? = nil, unlinkDomain: String? = nil) {
                self.addIp = addIp
                self.description = description
                self.linkDomain = linkDomain
                self.name = name
                self.removeIp = removeIp
                self.unlinkDomain = unlinkDomain
            }
        }
    }
}

extension Mailgun.API.V3.IpPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var ip: String
        public var poolId: String

        public init(ip: String, poolId: String) {
            self.ip = ip
            self.poolId = poolId
        }
    }
}

extension Mailgun.API.V3.IpPools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpsJson: Hashable, Sendable, JSON.Coded {
        public var ips: [String]

        public init(ips: [String]) {
            self.ips = ips
        }
    }
}
