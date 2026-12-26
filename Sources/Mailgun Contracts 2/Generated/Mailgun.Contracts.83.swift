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
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalApiListTrackerListResponse
            func create(_ request: MailgunContracts2.V2.Thresholds.Limits.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker
            func get(metric: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker
            func replace(metric: String, _ request: MailgunContracts2.V2.Thresholds.Limits.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(metric: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V2.Thresholds.Limits: HTTP.Interface {}

extension MailgunContracts2.V2.Thresholds.Limits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/thresholds/limits"
    }
}

extension MailgunContracts2.V2.Thresholds.Limits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/thresholds/limits"
        HTTP.Body.json(MailgunContracts2.V2.Thresholds.Limits.Request.Create.self)
    }
}

extension MailgunContracts2.V2.Thresholds.Limits.GetMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/thresholds/limits"
        \.metric
    }
}

extension MailgunContracts2.V2.Thresholds.Limits.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/thresholds/limits"
        \.metric
        HTTP.Body.json(MailgunContracts2.V2.Thresholds.Limits.Request.Replace.self)
    }
}

extension MailgunContracts2.V2.Thresholds.Limits.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/thresholds/limits"
        \.metric
    }
}

extension MailgunContracts2.V2.Thresholds.Limits {
    public enum Request {}
}

extension MailgunContracts2.V2.Thresholds.Limits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var limit: String
        public var subaccountId: String

        public init(metric: String, limit: String, subaccountId: String) {
            self.metric = metric
            self.limit = limit
            self.subaccountId = subaccountId
        }
    }
}

extension MailgunContracts2.V2.Thresholds.Limits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var limit: String
        public var subaccountId: String

        public init(metric: String, limit: String, subaccountId: String) {
            self.metric = metric
            self.limit = limit
            self.subaccountId = subaccountId
        }
    }
}
