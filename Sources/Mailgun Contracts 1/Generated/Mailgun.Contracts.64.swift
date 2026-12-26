public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts1.V3.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Match: Match.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts1.V3.Routes.Match.Request.GetQuery) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Routes.Match.Reply.Get
        }
    }
}

extension MailgunContracts1.V3.Routes.Match: HTTP.Interface {}

extension MailgunContracts1.V3.Routes.Match.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/routes/match"
        HTTP.Query.form(MailgunContracts1.V3.Routes.Match.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Routes.Match {
    public enum Request {}
}

extension MailgunContracts1.V3.Routes.Match.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var address: String

        public init(address: String) {
            self.address = address
        }
    }
}

extension MailgunContracts1.V3.Routes.Match {
    public enum Reply {}
}

extension MailgunContracts1.V3.Routes.Match.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var route: Mailgun.RouteResponse?

        public init(route: Mailgun.RouteResponse? = nil) {
            self.route = route
        }
    }
}
