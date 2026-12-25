public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5.Accounts.Limit.Custom {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monthly: Monthly.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiCustomMessageLimitResponse
            func replace(_ query: Mailgun.API.V5.Accounts.Limit.Custom.Monthly.Request.ReplaceQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess
            func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess
        }
    }
}

extension Mailgun.API.V5.Accounts.Limit.Custom.Monthly: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.Limit.Custom.Monthly.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/accounts/limit/custom/monthly"
    }
}

extension Mailgun.API.V5.Accounts.Limit.Custom.Monthly.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v5/accounts/limit/custom/monthly"
        HTTP.Query.form(Mailgun.API.V5.Accounts.Limit.Custom.Monthly.Request.ReplaceQuery.self)
    }
}

extension Mailgun.API.V5.Accounts.Limit.Custom.Monthly.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v5/accounts/limit/custom/monthly"
    }
}

extension Mailgun.API.V5.Accounts.Limit.Custom.Monthly {
    public enum Request {}
}

extension Mailgun.API.V5.Accounts.Limit.Custom.Monthly.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double

        public init(limit: Double) {
            self.limit = limit
        }
    }
}
