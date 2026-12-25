public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V2.Thresholds {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LimitsPrimary: LimitsPrimary.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker
            func create(_ request: Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker
            func replace(_ request: Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker
            func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary: HTTP.Interface {}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/thresholds/limits-primary"
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/thresholds/limits-primary"
        HTTP.Body.json(Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Create.self)
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/thresholds/limits-primary"
        HTTP.Body.json(Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Replace.self)
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/thresholds/limits-primary"
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary {
    public enum Request {}
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alertChannels: [Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Create.AlertChannels]
        public var warningPercOne: Int64?
        public var warningPercTwo: Int64?

        public init(alertChannels: [Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Create.AlertChannels], warningPercOne: Int64? = nil, warningPercTwo: Int64? = nil) {
            self.alertChannels = alertChannels
            self.warningPercOne = warningPercOne
            self.warningPercTwo = warningPercTwo
        }
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var alertChannels: [Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Replace.AlertChannels]
        public var warningPercOne: Int64?
        public var warningPercTwo: Int64?

        public init(alertChannels: [Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Replace.AlertChannels], warningPercOne: Int64? = nil, warningPercTwo: Int64? = nil) {
            self.alertChannels = alertChannels
            self.warningPercOne = warningPercOne
            self.warningPercTwo = warningPercTwo
        }
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Create {
    public enum AlertChannels: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case email
        case slack
        case webhook
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "email": .email
                case "slack": .slack
                case "webhook": .webhook
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .email: "email"
            case .slack: "slack"
            case .webhook: "webhook"
            case .other(let value): value
            }
        }
    }
}

extension Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Replace {
    public enum AlertChannels: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case email
        case slack
        case webhook
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "email": .email
                case "slack": .slack
                case "webhook": .webhook
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .email: "email"
            case .slack: "slack"
            case .webhook: "webhook"
            case .other(let value): value
            }
        }
    }
}
