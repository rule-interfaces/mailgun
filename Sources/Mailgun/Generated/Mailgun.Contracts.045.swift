public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Stats {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Total: Total.Interface, Sendable {
        public protocol Interface {
            var domains: Mailgun.API.V3.Stats.Total.Domains { get }
            func get(_ query: Mailgun.API.V3.Stats.Total.Request.GetQueryQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse
            func get(domain: String, _ query: Mailgun.API.V3.Stats.Total.Request.GetDomainQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse
        }
    }
}

extension Mailgun.API.V3.Stats.Total: HTTP.Interface {}

extension Mailgun.API.V3.Stats.Total.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/stats/total"
        HTTP.Query.form(Mailgun.API.V3.Stats.Total.Request.GetQueryQuery.self)
    }
}

extension Mailgun.API.V3.Stats.Total.GetDomain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "stats/total"
        HTTP.Query.form(Mailgun.API.V3.Stats.Total.Request.GetDomainQuery.self)
    }
}

extension Mailgun.API.V3.Stats.Total {
    public enum Request {}
}

extension Mailgun.API.V3.Stats.Total.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var event: String
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?

        public init(event: String, start: String? = nil, end: String? = nil, resolution: String? = nil, duration: String? = nil) {
            self.event = event
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
        }
    }
}

extension Mailgun.API.V3.Stats.Total.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainQuery: Hashable, Sendable, Form.Coded {
        public var event: String
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?

        public init(event: String, start: String? = nil, end: String? = nil, resolution: String? = nil, duration: String? = nil) {
            self.event = event
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
        }
    }
}
