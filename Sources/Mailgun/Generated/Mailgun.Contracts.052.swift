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
    public struct Unsubscribes: Unsubscribes.Interface, Sendable {
        public protocol Interface {
            var `import`: Mailgun.API.V3.Unsubscribes.Import { get }
            func get(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Unsubscribe
            func delete(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Removal
            func list(domainName: String, _ query: Mailgun.API.V3.Unsubscribes.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.UnsubscribePage
            func create(domainName: String, _ request: [Mailgun.Unsubscribe]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func clear(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Unsubscribes: HTTP.Interface {}

extension Mailgun.API.V3.Unsubscribes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "unsubscribes"
        \.address
    }
}

extension Mailgun.API.V3.Unsubscribes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "unsubscribes"
        \.address
    }
}

extension Mailgun.API.V3.Unsubscribes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "unsubscribes"
        HTTP.Query.form(Mailgun.API.V3.Unsubscribes.Request.ListQuery.self)
    }
}

extension Mailgun.API.V3.Unsubscribes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.domainName
        "unsubscribes"
        HTTP.Body.json([Mailgun.Unsubscribe].self)
    }
}

extension Mailgun.API.V3.Unsubscribes.Clear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "unsubscribes"
    }
}

extension Mailgun.API.V3.Unsubscribes {
    public enum Request {}
}

extension Mailgun.API.V3.Unsubscribes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?
        public var address: String?
        public var term: String?

        public init(limit: Int64? = nil, page: String? = nil, address: String? = nil, term: String? = nil) {
            self.limit = limit
            self.page = page
            self.address = address
            self.term = term
        }
    }
}
