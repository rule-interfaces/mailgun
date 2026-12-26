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
    public struct Filter: Filter.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts1.V3.Stats.Filter.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse
        }
    }
}

extension MailgunContracts1.V3.Stats.Filter: HTTP.Interface {}

extension MailgunContracts1.V3.Stats.Filter.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/stats/filter"
        HTTP.Query.form(MailgunContracts1.V3.Stats.Filter.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Stats.Filter {
    public enum Request {}
}

extension MailgunContracts1.V3.Stats.Filter.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var event: String
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?
        public var filter: String?
        public var group: String?

        public init(event: String, start: String? = nil, end: String? = nil, resolution: String? = nil, duration: String? = nil, filter: String? = nil, group: String? = nil) {
            self.event = event
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
            self.filter = filter
            self.group = group
        }
    }
}
