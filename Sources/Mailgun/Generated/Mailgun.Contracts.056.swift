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
    public struct Complaints: Complaints.Interface, Sendable {
        public protocol Interface {
            var `import`: Mailgun.API.V3.Complaints.Import { get }
            func get(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Complaint
            func delete(domainName: String, address: String) async throws(Mailgun.Failure) -> Mailgun.Removal
            func list(domainName: String, _ query: Mailgun.API.V3.Complaints.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.ComplaintPage
            func create(domainName: String, _ request: [Mailgun.Complaint]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func clear(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Complaints: HTTP.Interface {}

extension Mailgun.API.V3.Complaints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "complaints"
        \.address
    }
}

extension Mailgun.API.V3.Complaints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "complaints"
        \.address
    }
}

extension Mailgun.API.V3.Complaints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "complaints"
        HTTP.Query.form(Mailgun.API.V3.Complaints.Request.ListQuery.self)
    }
}

extension Mailgun.API.V3.Complaints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.domainName
        "complaints"
        HTTP.Body.json([Mailgun.Complaint].self)
    }
}

extension Mailgun.API.V3.Complaints.Clear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "complaints"
    }
}

extension Mailgun.API.V3.Complaints {
    public enum Request {}
}

extension Mailgun.API.V3.Complaints.Request {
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
