public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Tag.Stats {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregates: Aggregates.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: Mailgun.API.V3.Tag.Stats.Aggregates.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiTagAggregateResponse
        }
    }
}

extension Mailgun.API.V3.Tag.Stats.Aggregates: HTTP.Interface {}

extension Mailgun.API.V3.Tag.Stats.Aggregates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "tag/stats/aggregates"
        HTTP.Query.form(Mailgun.API.V3.Tag.Stats.Aggregates.Request.GetQuery.self)
    }
}

extension Mailgun.API.V3.Tag.Stats.Aggregates {
    public enum Request {}
}

extension Mailgun.API.V3.Tag.Stats.Aggregates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var tag: String
        public var type: String

        public init(tag: String, type: String) {
            self.tag = tag
            self.type = type
        }
    }
}
