public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Thresholds.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertListResponse
            func create(_ request: MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertItem
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertItem
            func replace(name: String, _ request: MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(name: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send: HTTP.Interface {}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/thresholds/alerts/send"
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/thresholds/alerts/send"
        HTTP.Body.json(MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/thresholds/alerts/send"
        \.name
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/thresholds/alerts/send"
        \.name
        HTTP.Body.json(MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/thresholds/alerts/send"
        \.name
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send {
    public enum Request {}
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var metric: String
        public var comparator: String
        public var limit: String
        public var dimension: String
        public var period: String?
        public var description: String?
        public var alertChannels: [MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create.AlertChannels]?
        public var filters: [Mailgun.GithubComMailgunThresholdsApiFilter]?

        public init(
            name: String,
            metric: String,
            comparator: String,
            limit: String,
            dimension: String,
            period: String? = nil,
            description: String? = nil,
            alertChannels: [MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create.AlertChannels]? = nil,
            filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
        ) {
            self.name = name
            self.metric = metric
            self.comparator = comparator
            self.limit = limit
            self.dimension = dimension
            self.period = period
            self.description = description
            self.alertChannels = alertChannels
            self.filters = filters
        }
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var metric: String
        public var comparator: String
        public var limit: String
        public var dimension: String
        public var period: String?
        public var description: String?
        public var alertChannels: [MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace.AlertChannels]?
        public var filters: [Mailgun.GithubComMailgunThresholdsApiFilter]?

        public init(
            name: String,
            metric: String,
            comparator: String,
            limit: String,
            dimension: String,
            period: String? = nil,
            description: String? = nil,
            alertChannels: [MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace.AlertChannels]? = nil,
            filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
        ) {
            self.name = name
            self.metric = metric
            self.comparator = comparator
            self.limit = limit
            self.dimension = dimension
            self.period = period
            self.description = description
            self.alertChannels = alertChannels
            self.filters = filters
        }
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create.AlertChannels {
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

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Create {
    public enum AlertChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case slack
        case webhook
        case other(String)
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace.AlertChannels {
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

extension MailgunContracts2.V1.Thresholds.Alerts.Send.Request.Replace {
    public enum AlertChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case slack
        case webhook
        case other(String)
    }
}
