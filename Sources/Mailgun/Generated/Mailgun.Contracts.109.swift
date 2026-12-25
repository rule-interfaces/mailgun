import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V1.Analytics {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mailgun.API.V1.Analytics.Metrics.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAnalyticsInternalApiRegularMetricsResponse
        }
    }
}

extension Mailgun.API.V1.Analytics.Metrics: HTTP.Interface {}

extension Mailgun.API.V1.Analytics.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/analytics/metrics"
        HTTP.Body.json(Mailgun.API.V1.Analytics.Metrics.Request.Create.self)
    }
}

extension Mailgun.API.V1.Analytics.Metrics {
    public enum Request {}
}

extension Mailgun.API.V1.Analytics.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?
        public var dimensions: [Mailgun.API.V1.Analytics.Metrics.Request.Create.Dimensions]?
        public var metrics: [String]?
        public var filter: Mailgun.API.V1.Analytics.Metrics.Request.Create.Filter?
        public var includeSubaccounts: Bool?
        public var includeAggregates: Bool?

        public init(
            start: String? = nil,
            end: String? = nil,
            resolution: String? = nil,
            duration: String? = nil,
            dimensions: [Mailgun.API.V1.Analytics.Metrics.Request.Create.Dimensions]? = nil,
            metrics: [String]? = nil,
            filter: Mailgun.API.V1.Analytics.Metrics.Request.Create.Filter? = nil,
            includeSubaccounts: Bool? = nil,
            includeAggregates: Bool? = nil
        ) {
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
            self.dimensions = dimensions
            self.metrics = metrics
            self.filter = filter
            self.includeSubaccounts = includeSubaccounts
            self.includeAggregates = includeAggregates
        }
    }
}

extension Mailgun.API.V1.Analytics.Metrics.Request.Create {
    public enum Dimensions: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case bot
        case country
        case ipPool
        case recipientDomain
        case recipientProvider
        case ip
        case domain
        case tag
        case device
        case subaccount
        case time
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "bot": .bot
                case "country": .country
                case "ip_pool": .ipPool
                case "recipient_domain": .recipientDomain
                case "recipient_provider": .recipientProvider
                case "ip": .ip
                case "domain": .domain
                case "tag": .tag
                case "device": .device
                case "subaccount": .subaccount
                case "time": .time
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .bot: "bot"
            case .country: "country"
            case .ipPool: "ip_pool"
            case .recipientDomain: "recipient_domain"
            case .recipientProvider: "recipient_provider"
            case .ip: "ip"
            case .domain: "domain"
            case .tag: "tag"
            case .device: "device"
            case .subaccount: "subaccount"
            case .time: "time"
            case .other(let value): value
            }
        }
    }
}

extension Mailgun.API.V1.Analytics.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("AND")
        public var aND: [Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate]

        public init(aND: [Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate]) {
            self.aND = aND
        }
    }
}
