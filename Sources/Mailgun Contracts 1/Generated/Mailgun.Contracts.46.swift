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

extension MailgunContracts1.V3.Tag {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var aggregates: MailgunContracts1.V3.Tag.Stats.Aggregates { get }
            func get(domain: String, _ query: MailgunContracts1.V3.Tag.Stats.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse
        }
    }
}

extension MailgunContracts1.V3.Tag.Stats: HTTP.Interface {}

extension MailgunContracts1.V3.Tag.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "tag/stats"
        HTTP.Query.form(MailgunContracts1.V3.Tag.Stats.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Tag.Stats {
    public enum Request {}
}

extension MailgunContracts1.V3.Tag.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var event: String
        public var tag: String
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?
        public var provider: String?
        public var device: String?
        public var country: String?

        public init(
            event: String,
            tag: String,
            start: String? = nil,
            end: String? = nil,
            resolution: String? = nil,
            duration: String? = nil,
            provider: String? = nil,
            device: String? = nil,
            country: String? = nil
        ) {
            self.event = event
            self.tag = tag
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
            self.provider = provider
            self.device = device
            self.country = country
        }
    }
}
