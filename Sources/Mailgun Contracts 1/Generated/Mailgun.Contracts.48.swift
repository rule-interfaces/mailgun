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

extension MailgunContracts1.V3.Stats.Total {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts1.V3.Stats.Total.Domains.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse
        }
    }
}

extension MailgunContracts1.V3.Stats.Total.Domains: HTTP.Interface {}

extension MailgunContracts1.V3.Stats.Total.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/stats/total/domains"
        HTTP.Query.form(MailgunContracts1.V3.Stats.Total.Domains.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Stats.Total.Domains {
    public enum Request {}
}

extension MailgunContracts1.V3.Stats.Total.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var event: String
        public var timestamp: String
        public var limit: String?
        public var resolution: String?

        public init(event: String, timestamp: String, limit: String? = nil, resolution: String? = nil) {
            self.event = event
            self.timestamp = timestamp
            self.limit = limit
            self.resolution = resolution
        }
    }
}
