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

extension MailgunContracts2.V1.Dkim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func get(_ request: MailgunContracts2.V1.Dkim.Keys.Request.Get) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiDomainKeyListResponse
            func create(_ request: MailgunContracts2.V1.Dkim.Keys.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiDomainKeyResponse
            func delete(_ query: MailgunContracts2.V1.Dkim.Keys.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.Dkim.Keys: HTTP.Interface {}

extension MailgunContracts2.V1.Dkim.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dkim/keys"
        HTTP.Body.multipart(MailgunContracts2.V1.Dkim.Keys.Request.Get.self)
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dkim/keys"
        HTTP.Body.multipart(MailgunContracts2.V1.Dkim.Keys.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dkim/keys"
        HTTP.Query.form(MailgunContracts2.V1.Dkim.Keys.Request.DeleteQuery.self)
    }
}

extension MailgunContracts2.V1.Dkim.Keys {
    public enum Request {}
}

extension MailgunContracts2.V1.Dkim.Keys.Request {
    public struct Get: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var page: String
        public var limit: Int64
        public var signingDomain: String?
        public var selector: String?

        public init(page: String, limit: Int64, signingDomain: String? = nil, selector: String? = nil) {
            self.page = page
            self.limit = limit
            self.signingDomain = signingDomain
            self.selector = selector
        }
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var signingDomain: String
        public var selector: String
        public var bits: Int64?
        public var pem: String?

        public init(signingDomain: String, selector: String, bits: Int64? = nil, pem: String? = nil) {
            self.signingDomain = signingDomain
            self.selector = selector
            self.bits = bits
            self.pem = pem
        }
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var signingDomain: String
        public var selector: String

        public init(signingDomain: String, selector: String) {
            self.signingDomain = signingDomain
            self.selector = selector
        }
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Request.Get {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(page: values.page, limit: values.limit, signingDomain: values.signingDomain, selector: values.selector)
    }

    public var values: Values { .init(page: page, limit: limit, signingDomain: signingDomain, selector: selector) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Request.Get {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var page: String
        public var limit: Int64
        public var signingDomain: String?
        public var selector: String?

        public init(page: String, limit: Int64, signingDomain: String? = nil, selector: String? = nil) {
            self.page = page
            self.limit = limit
            self.signingDomain = signingDomain
            self.selector = selector
        }
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(signingDomain: values.signingDomain, selector: values.selector, bits: values.bits, pem: values.pem)
    }

    public var values: Values { .init(signingDomain: signingDomain, selector: selector, bits: bits, pem: pem) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V1.Dkim.Keys.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var signingDomain: String
        public var selector: String
        public var bits: Int64?
        public var pem: String?

        public init(signingDomain: String, selector: String, bits: Int64? = nil, pem: String? = nil) {
            self.signingDomain = signingDomain
            self.selector = selector
            self.bits = bits
            self.pem = pem
        }
    }
}
