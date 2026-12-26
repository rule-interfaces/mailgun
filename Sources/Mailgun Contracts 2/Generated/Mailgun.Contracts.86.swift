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
public import Mailgun_Types

extension MailgunContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpWhitelist: IpWhitelist.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
            func create(_ request: MailgunContracts2.V2.IpWhitelist.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
            func replace(_ request: MailgunContracts2.V2.IpWhitelist.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
            func delete(_ query: MailgunContracts2.V2.IpWhitelist.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp
        }
    }
}

extension MailgunContracts2.V2.IpWhitelist: HTTP.Interface {}

extension MailgunContracts2.V2.IpWhitelist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ip_whitelist"
    }
}

extension MailgunContracts2.V2.IpWhitelist.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/ip_whitelist"
        HTTP.Body.multipart(MailgunContracts2.V2.IpWhitelist.Request.Create.self)
    }
}

extension MailgunContracts2.V2.IpWhitelist.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/ip_whitelist"
        HTTP.Body.multipart(MailgunContracts2.V2.IpWhitelist.Request.Replace.self)
    }
}

extension MailgunContracts2.V2.IpWhitelist.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/ip_whitelist"
        HTTP.Query.form(MailgunContracts2.V2.IpWhitelist.Request.DeleteQuery.self)
    }
}

extension MailgunContracts2.V2.IpWhitelist {
    public enum Request {}
}

extension MailgunContracts2.V2.IpWhitelist.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String
        public var description: String?

        public init(address: String, description: String? = nil) {
            self.address = address
            self.description = description
        }
    }
}

extension MailgunContracts2.V2.IpWhitelist.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String
        public var description: String?

        public init(address: String, description: String? = nil) {
            self.address = address
            self.description = description
        }
    }
}

extension MailgunContracts2.V2.IpWhitelist.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var address: String

        public init(address: String) {
            self.address = address
        }
    }
}

extension MailgunContracts2.V2.IpWhitelist.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(address: values.address, description: values.description)
    }

    public var values: Values { .init(address: address, description: description) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V2.IpWhitelist.Request.Create {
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

extension MailgunContracts2.V2.IpWhitelist.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(address: values.address, description: values.description)
    }

    public var values: Values { .init(address: address, description: description) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V2.IpWhitelist.Request.Replace {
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
