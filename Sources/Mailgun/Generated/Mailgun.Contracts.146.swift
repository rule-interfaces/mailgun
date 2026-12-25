import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5.Accounts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subaccounts: Subaccounts.Interface, Sendable {
        public protocol Interface {
            var ipPools: Mailgun.API.V5.Accounts.Subaccounts.IpPools { get }
            var ipPool: Mailgun.API.V5.Accounts.Subaccounts.IpPool { get }
            var limit: Mailgun.API.V5.Accounts.Subaccounts.Limit { get }
            var features: Mailgun.API.V5.Accounts.Subaccounts.Features { get }
            func get(subaccountId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse
            func get(_ query: Mailgun.API.V5.Accounts.Subaccounts.Request.GetQueryQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountListResponse
            func create(_ query: Mailgun.API.V5.Accounts.Subaccounts.Request.CreateQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse
            func delete(_ headers: Mailgun.API.V5.Accounts.Subaccounts.Request.DeleteHeaders) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage
            func disable(subaccountId: String, _ query: Mailgun.API.V5.Accounts.Subaccounts.Request.DisableQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse
            func enable(subaccountId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.Subaccounts.GetSubaccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/accounts/subaccounts"
        \.subaccountId
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/accounts/subaccounts"
        HTTP.Query.form(Mailgun.API.V5.Accounts.Subaccounts.Request.GetQueryQuery.self)
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v5/accounts/subaccounts"
        HTTP.Query.form(Mailgun.API.V5.Accounts.Subaccounts.Request.CreateQuery.self)
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v5/accounts/subaccounts"
        HTTP.Header.record(Mailgun.API.V5.Accounts.Subaccounts.Request.DeleteHeaders.self)
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v5/accounts/subaccounts"
        \.subaccountId
        "disable"
        HTTP.Query.form(Mailgun.API.V5.Accounts.Subaccounts.Request.DisableQuery.self)
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v5/accounts/subaccounts"
        \.subaccountId
        "enable"
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts {
    public enum Request {}
}

extension Mailgun.API.V5.Accounts.Subaccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var sort: Mailgun.API.V5.Accounts.Subaccounts.Request.GetQueryQuery.Sort?
        public var filter: String?
        public var limit: Int64?
        public var skip: Int64?
        public var enabled: Bool?
        public var closed: Bool?

        public init(
            sort: Mailgun.API.V5.Accounts.Subaccounts.Request.GetQueryQuery.Sort? = nil,
            filter: String? = nil,
            limit: Int64? = nil,
            skip: Int64? = nil,
            enabled: Bool? = nil,
            closed: Bool? = nil
        ) {
            self.sort = sort
            self.filter = filter
            self.limit = limit
            self.skip = skip
            self.enabled = enabled
            self.closed = closed
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunOnBehalfOf: String

        public init(xMailgunOnBehalfOf: String) {
            self.xMailgunOnBehalfOf = xMailgunOnBehalfOf
        }

        public static var names: [String] { ["X-Mailgun-On-Behalf-Of"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xMailgunOnBehalfOf: values.xMailgunOnBehalfOf)
        }

        public var values: Values { .init(xMailgunOnBehalfOf: xMailgunOnBehalfOf) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Mailgun-On-Behalf-Of")
            public var xMailgunOnBehalfOf: String

            public init(xMailgunOnBehalfOf: String) {
                self.xMailgunOnBehalfOf = xMailgunOnBehalfOf
            }
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var reason: String?
        public var note: String?

        public init(reason: String? = nil, note: String? = nil) {
            self.reason = reason
            self.note = note
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Request.GetQueryQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
