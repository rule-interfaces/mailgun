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
import JSON

extension Mailgun.API.V2 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpWhitelist: IpWhitelist.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
            func create(_ request: Mailgun.API.V2.IpWhitelist.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
            func replace(_ request: Mailgun.API.V2.IpWhitelist.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
            func delete(_ query: Mailgun.API.V2.IpWhitelist.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
        }
    }
}

extension Mailgun.API.V2.IpWhitelist: HTTP.Interface {}

extension Mailgun.API.V2.IpWhitelist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ip_whitelist"
    }
}

extension Mailgun.API.V2.IpWhitelist.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/ip_whitelist"
        HTTP.Body.multipart(Mailgun.API.V2.IpWhitelist.Request.Create.self)
    }
}

extension Mailgun.API.V2.IpWhitelist.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/ip_whitelist"
        HTTP.Body.multipart(Mailgun.API.V2.IpWhitelist.Request.Replace.self)
    }
}

extension Mailgun.API.V2.IpWhitelist.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/ip_whitelist"
        HTTP.Query.form(Mailgun.API.V2.IpWhitelist.Request.DeleteQuery.self)
    }
}

extension Mailgun.API.V2.IpWhitelist {
    public enum Request {}
}

extension Mailgun.API.V2.IpWhitelist.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String
        public var description: String?

        public init(address: String, description: String? = nil) {
            self.address = address
            self.description = description
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(address: values.address, description: values.description)
        }

        public var values: Values { .init(address: address, description: description) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var address: String
            public var description: String?

            public init(address: String, description: String? = nil) {
                self.address = address
                self.description = description
            }
        }
    }
}

extension Mailgun.API.V2.IpWhitelist.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String
        public var description: String?

        public init(address: String, description: String? = nil) {
            self.address = address
            self.description = description
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(address: values.address, description: values.description)
        }

        public var values: Values { .init(address: address, description: description) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var address: String
            public var description: String?

            public init(address: String, description: String? = nil) {
                self.address = address
                self.description = description
            }
        }
    }
}

extension Mailgun.API.V2.IpWhitelist.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var address: String

        public init(address: String) {
            self.address = address
        }
    }
}
