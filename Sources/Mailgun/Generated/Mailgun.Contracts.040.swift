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
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: Mailgun.API.V3.Tags.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiTagListResponse
        }
    }
}

extension Mailgun.API.V3.Tags: HTTP.Interface {}

extension Mailgun.API.V3.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "tags"
        HTTP.Query.form(Mailgun.API.V3.Tags.Request.GetQuery.self)
    }
}

extension Mailgun.API.V3.Tags {
    public enum Request {}
}

extension Mailgun.API.V3.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: String?
        public var limit: Int64?
        public var tag: String?
        public var prefix: String?

        public init(page: String? = nil, limit: Int64? = nil, tag: String? = nil, prefix: String? = nil) {
            self.page = page
            self.limit = limit
            self.tag = tag
            self.prefix = prefix
        }
    }
}
