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

extension Mailgun.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var `public`: Mailgun.API.V1.Keys.Public { get }
            func list(_ query: Mailgun.API.V1.Keys.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysKeysResp
            func create(_ request: Mailgun.API.V1.Keys.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysCreateKeyResp
            func delete(keyId: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V1.Keys: HTTP.Interface {}

extension Mailgun.API.V1.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/keys"
        HTTP.Query.form(Mailgun.API.V1.Keys.Request.ListQuery.self)
    }
}

extension Mailgun.API.V1.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/keys"
        HTTP.Body.multipart(Mailgun.API.V1.Keys.Request.Create.self)
    }
}

extension Mailgun.API.V1.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/keys"
        \.keyId
    }
}

extension Mailgun.API.V1.Keys {
    public enum Request {}
}

extension Mailgun.API.V1.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domainName: String?
        public var kind: Mailgun.API.V1.Keys.Request.ListQuery.Kind?

        public init(domainName: String? = nil, kind: Mailgun.API.V1.Keys.Request.ListQuery.Kind? = nil) {
            self.domainName = domainName
            self.kind = kind
        }
    }
}

extension Mailgun.API.V1.Keys.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var role: Mailgun.API.V1.Keys.Request.Create.Values.Role
        public var domainName: String?
        public var kind: Mailgun.API.V1.Keys.Request.Create.Values.Kind?
        public var description: String?
        public var expiration: Int64?
        public var userId: String?
        public var userName: String?
        public var email: String?

        public init(
            role: Mailgun.API.V1.Keys.Request.Create.Values.Role,
            domainName: String? = nil,
            kind: Mailgun.API.V1.Keys.Request.Create.Values.Kind? = nil,
            description: String? = nil,
            expiration: Int64? = nil,
            userId: String? = nil,
            userName: String? = nil,
            email: String? = nil
        ) {
            self.role = role
            self.domainName = domainName
            self.kind = kind
            self.description = description
            self.expiration = expiration
            self.userId = userId
            self.userName = userName
            self.email = email
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(
                role: values.role,
                domainName: values.domainName,
                kind: values.kind,
                description: values.description,
                expiration: values.expiration,
                userId: values.userId,
                userName: values.userName,
                email: values.email
            )
        }

        public var values: Values { .init(role: role, domainName: domainName, kind: kind, description: description, expiration: expiration, userId: userId, userName: userName, email: email) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var role: Mailgun.API.V1.Keys.Request.Create.Values.Role
            public var domainName: String?
            public var kind: Mailgun.API.V1.Keys.Request.Create.Values.Kind?
            public var description: String?
            public var expiration: Int64?
            public var userId: String?
            public var userName: String?
            public var email: String?

            public init(
                role: Mailgun.API.V1.Keys.Request.Create.Values.Role,
                domainName: String? = nil,
                kind: Mailgun.API.V1.Keys.Request.Create.Values.Kind? = nil,
                description: String? = nil,
                expiration: Int64? = nil,
                userId: String? = nil,
                userName: String? = nil,
                email: String? = nil
            ) {
                self.role = role
                self.domainName = domainName
                self.kind = kind
                self.description = description
                self.expiration = expiration
                self.userId = userId
                self.userName = userName
                self.email = email
            }
        }
    }
}

extension Mailgun.API.V1.Keys.Request.ListQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded {
        case domain
        case user
        case web
    }
}

extension Mailgun.API.V1.Keys.Request.Create.Values {
    public enum Kind: String, Hashable, Sendable, Form.Coded {
        case domain
        case user
        case web
    }
}

extension Mailgun.API.V1.Keys.Request.Create.Values {
    public enum Role: String, Hashable, Sendable, Form.Coded {
        case admin
        case basic
        case sending
        case developer
    }
}
