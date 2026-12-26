public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Thresholds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitListResponse
            func create(_ request: MailgunContracts2.V1.Thresholds.Limits.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem
            func replace(name: String, _ request: MailgunContracts2.V1.Thresholds.Limits.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(name: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.Thresholds.Limits: HTTP.Interface {}

extension MailgunContracts2.V1.Thresholds.Limits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/thresholds/limits"
    }
}

extension MailgunContracts2.V1.Thresholds.Limits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/thresholds/limits"
        HTTP.Body.json(MailgunContracts2.V1.Thresholds.Limits.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Thresholds.Limits.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/thresholds/limits"
        \.name
    }
}

extension MailgunContracts2.V1.Thresholds.Limits.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/thresholds/limits"
        \.name
        HTTP.Body.json(MailgunContracts2.V1.Thresholds.Limits.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.Thresholds.Limits.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/thresholds/limits"
        \.name
    }
}

extension MailgunContracts2.V1.Thresholds.Limits {
    public enum Request {}
}

extension MailgunContracts2.V1.Thresholds.Limits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var metric: String
        public var comparator: String
        public var limit: String
        public var dimension: String
        public var period: String?
        public var description: String?
        public var filters: [Mailgun.GithubComMailgunThresholdsApiFilter]?

        public init(
            name: String,
            metric: String,
            comparator: String,
            limit: String,
            dimension: String,
            period: String? = nil,
            description: String? = nil,
            filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
        ) {
            self.name = name
            self.metric = metric
            self.comparator = comparator
            self.limit = limit
            self.dimension = dimension
            self.period = period
            self.description = description
            self.filters = filters
        }
    }
}

extension MailgunContracts2.V1.Thresholds.Limits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var metric: String
        public var comparator: String
        public var limit: String
        public var dimension: String
        public var period: String?
        public var description: String?
        public var filters: [Mailgun.GithubComMailgunThresholdsApiFilter]?

        public init(
            name: String,
            metric: String,
            comparator: String,
            limit: String,
            dimension: String,
            period: String? = nil,
            description: String? = nil,
            filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
        ) {
            self.name = name
            self.metric = metric
            self.comparator = comparator
            self.limit = limit
            self.dimension = dimension
            self.period = period
            self.description = description
            self.filters = filters
        }
    }
}
