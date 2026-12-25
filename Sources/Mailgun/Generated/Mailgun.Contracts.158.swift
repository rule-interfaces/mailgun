public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var me: Mailgun.API.V5.Users.Me { get }
            func get(_ query: Mailgun.API.V5.Users.Request.GetQueryQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserListResponse
            func get(userId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserResponse
        }
    }
}

extension Mailgun.API.V5.Users: HTTP.Interface {}

extension Mailgun.API.V5.Users.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/users"
        HTTP.Query.form(Mailgun.API.V5.Users.Request.GetQueryQuery.self)
    }
}

extension Mailgun.API.V5.Users.GetUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/users"
        \.userId
    }
}

extension Mailgun.API.V5.Users {
    public enum Request {}
}

extension Mailgun.API.V5.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var role: Mailgun.API.V5.Users.Request.GetQueryQuery.Role?
        public var limit: Int64?
        public var skip: Int64?

        public init(role: Mailgun.API.V5.Users.Request.GetQueryQuery.Role? = nil, limit: Int64? = nil, skip: Int64? = nil) {
            self.role = role
            self.limit = limit
            self.skip = skip
        }
    }
}

extension Mailgun.API.V5.Users.Request.GetQueryQuery {
    public enum Role: String, Hashable, Sendable, Form.Coded {
        case basic
        case billing
        case support
        case developer
        case admin
    }
}
