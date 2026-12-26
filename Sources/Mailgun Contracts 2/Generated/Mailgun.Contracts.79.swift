public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var me: MailgunContracts2.V5.Users.Me { get }
            func get(_ query: MailgunContracts2.V5.Users.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserListResponse
            func get(userId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserResponse
        }
    }
}

extension MailgunContracts2.V5.Users: HTTP.Interface {}

extension MailgunContracts2.V5.Users.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/users"
        HTTP.Query.form(MailgunContracts2.V5.Users.Request.GetQuery.self)
    }
}

extension MailgunContracts2.V5.Users.GetUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v5/users/me")
        "v5/users"
        \.userId
    }
}

extension MailgunContracts2.V5.Users {
    public enum Request {}
}

extension MailgunContracts2.V5.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var role: MailgunContracts2.V5.Users.Request.GetQuery.Role?
        public var limit: Int64?
        public var skip: Int64?

        public init(role: MailgunContracts2.V5.Users.Request.GetQuery.Role? = nil, limit: Int64? = nil, skip: Int64? = nil) {
            self.role = role
            self.limit = limit
            self.skip = skip
        }
    }
}

extension MailgunContracts2.V5.Users.Request.GetQuery.Role {
    public var description: String { rawValue }
}

extension MailgunContracts2.V5.Users.Request.GetQuery {
    public enum Role: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case basic
        case billing
        case support
        case developer
        case admin
    }
}
