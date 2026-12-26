public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Total: Total.Interface, Sendable {
        public protocol Interface {
            var domains: MailgunContracts1.V3.Stats.Total.Domains { get }
            func get(_ query: MailgunContracts1.V3.Stats.Total.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse
            func get(domain: String, _ query: MailgunContracts1.V3.Stats.Total.Request.GetDomainQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse
        }
    }
}

extension MailgunContracts1.V3.Stats.Total: HTTP.Interface {}

extension MailgunContracts1.V3.Stats.Total.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/stats/total"
        HTTP.Query.form(MailgunContracts1.V3.Stats.Total.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Stats.Total.GetDomain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "stats/total"
        HTTP.Query.form(MailgunContracts1.V3.Stats.Total.Request.GetDomainQuery.self)
    }
}

extension MailgunContracts1.V3.Stats.Total {
    public enum Request {}
}

extension MailgunContracts1.V3.Stats.Total.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension MailgunContracts1.V3.Stats.Total.Request {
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
