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

extension Mailgun.API.V3.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(domainName: String, _ query: Mailgun.API.V3.Domains.Credentials.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsListCredsResp
            func create(domainName: String, _ request: Mailgun.API.V3.Domains.Credentials.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsCreateCredsResp
            func delete(domainName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsDeleteDomainCredsResp
            func replace(
                domainName: String,
                spec: String,
                _ request: Mailgun.API.V3.Domains.Credentials.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsCreateCredsResp
            func delete(domainName: String, spec: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsDeleteCredsResp
        }
    }
}

extension Mailgun.API.V3.Domains.Credentials: HTTP.Interface {}

extension Mailgun.API.V3.Domains.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domainName
        "credentials"
        HTTP.Query.form(Mailgun.API.V3.Domains.Credentials.Request.ListQuery.self)
    }
}

extension Mailgun.API.V3.Domains.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/domains"
        \.domainName
        "credentials"
        HTTP.Body.multipart(Mailgun.API.V3.Domains.Credentials.Request.Create.self)
    }
}

extension Mailgun.API.V3.Domains.Credentials.DeleteDomainName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/domains"
        \.domainName
        "credentials"
    }
}

extension Mailgun.API.V3.Domains.Credentials.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.domainName
        "credentials"
        \.spec
        HTTP.Body.multipart(Mailgun.API.V3.Domains.Credentials.Request.Replace.self)
    }
}

extension Mailgun.API.V3.Domains.Credentials.DeleteDomainNameSpec: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/domains"
        \.domainName
        "credentials"
        \.spec
    }
}

extension Mailgun.API.V3.Domains.Credentials {
    public enum Request {}
}

extension Mailgun.API.V3.Domains.Credentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var skip: Int64?
        public var limit: Int64?

        public init(skip: Int64? = nil, limit: Int64? = nil) {
            self.skip = skip
            self.limit = limit
        }
    }
}

extension Mailgun.API.V3.Domains.Credentials.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var login: String
        public var mailbox: String?
        public var system: Bool?
        public var password: String?

        public init(login: String, mailbox: String? = nil, system: Bool? = nil, password: String? = nil) {
            self.login = login
            self.mailbox = mailbox
            self.system = system
            self.password = password
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(login: values.login, mailbox: values.mailbox, system: values.system, password: values.password)
        }

        public var values: Values { .init(login: login, mailbox: mailbox, system: system, password: password) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var login: String
            public var mailbox: String?
            public var system: Bool?
            public var password: String?

            public init(login: String, mailbox: String? = nil, system: Bool? = nil, password: String? = nil) {
                self.login = login
                self.mailbox = mailbox
                self.system = system
                self.password = password
            }
        }
    }
}

extension Mailgun.API.V3.Domains.Credentials.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var password: String?

        public init(password: String? = nil) {
            self.password = password
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(password: values.password)
        }

        public var values: Values { .init(password: password) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var password: String?

            public init(password: String? = nil) {
                self.password = password
            }
        }
    }
}
