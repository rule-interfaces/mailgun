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
    public struct IpWarmups: IpWarmups.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Mailgun.API.V3.IpWarmups.Request.GetQueryQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func get(addr: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func update(addr: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(addr: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.IpWarmups: HTTP.Interface {}

extension Mailgun.API.V3.IpWarmups.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ip_warmups"
        HTTP.Query.form(Mailgun.API.V3.IpWarmups.Request.GetQueryQuery.self)
    }
}

extension Mailgun.API.V3.IpWarmups.GetAddr: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ip_warmups"
        \.addr
    }
}

extension Mailgun.API.V3.IpWarmups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ip_warmups"
        \.addr
    }
}

extension Mailgun.API.V3.IpWarmups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ip_warmups"
        \.addr
    }
}

extension Mailgun.API.V3.IpWarmups {
    public enum Request {}
}

extension Mailgun.API.V3.IpWarmups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var page: String?
        public var limit: String?

        public init(page: String? = nil, limit: String? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}
