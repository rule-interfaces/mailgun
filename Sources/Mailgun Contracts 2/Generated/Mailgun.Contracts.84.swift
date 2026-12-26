public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V2.Thresholds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LimitsPrimary: LimitsPrimary.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker
            func create(_ request: MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker
            func replace(_ request: MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker
            func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary: HTTP.Interface {}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/thresholds/limits-primary"
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/thresholds/limits-primary"
        HTTP.Body.json(MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create.self)
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/thresholds/limits-primary"
        HTTP.Body.json(MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace.self)
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/thresholds/limits-primary"
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary {
    public enum Request {}
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alertChannels: [MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create.AlertChannels]
        public var warningPercOne: Int32?
        public var warningPercTwo: Int32?

        public init(alertChannels: [MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create.AlertChannels], warningPercOne: Int32? = nil, warningPercTwo: Int32? = nil) {
            self.alertChannels = alertChannels
            self.warningPercOne = warningPercOne
            self.warningPercTwo = warningPercTwo
        }
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var alertChannels: [MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace.AlertChannels]
        public var warningPercOne: Int32?
        public var warningPercTwo: Int32?

        public init(alertChannels: [MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace.AlertChannels], warningPercOne: Int32? = nil, warningPercTwo: Int32? = nil) {
            self.alertChannels = alertChannels
            self.warningPercOne = warningPercOne
            self.warningPercTwo = warningPercTwo
        }
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create.AlertChannels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "slack": .slack
            case "webhook": .webhook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .slack: "slack"
        case .webhook: "webhook"
        case .other(let value): value
        }
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Create {
    public enum AlertChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case slack
        case webhook
        case other(String)
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace.AlertChannels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "slack": .slack
            case "webhook": .webhook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .slack: "slack"
        case .webhook: "webhook"
        case .other(let value): value
        }
    }
}

extension MailgunContracts2.V2.Thresholds.LimitsPrimary.Request.Replace {
    public enum AlertChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case slack
        case webhook
        case other(String)
    }
}
