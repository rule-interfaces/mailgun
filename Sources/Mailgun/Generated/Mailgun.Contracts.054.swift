public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bounces: Bounces.Interface, Sendable {
        public protocol Interface {
            var `import`: Mailgun.API.V3.Bounces.Import { get }
            func get(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Bounce
            func delete(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Removal
            func list(domainName: String, _ query: Mailgun.API.V3.Bounces.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.BouncePage
            func create(domainName: String, _ request: [Mailgun.Bounce]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func clear(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Bounces: HTTP.Interface {}

extension Mailgun.API.V3.Bounces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "bounces"
        \.address
    }
}

extension Mailgun.API.V3.Bounces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "bounces"
        \.address
    }
}

extension Mailgun.API.V3.Bounces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "bounces"
        HTTP.Query.form(Mailgun.API.V3.Bounces.Request.ListQuery.self)
    }
}

extension Mailgun.API.V3.Bounces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.domainName
        "bounces"
        HTTP.Body.json([Mailgun.Bounce].self)
    }
}

extension Mailgun.API.V3.Bounces.Clear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "bounces"
    }
}

extension Mailgun.API.V3.Bounces {
    public enum Request {}
}

extension Mailgun.API.V3.Bounces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?
        public var term: String?

        public init(limit: Int64? = nil, page: String? = nil, term: String? = nil) {
            self.limit = limit
            self.page = page
            self.term = term
        }
    }
}
