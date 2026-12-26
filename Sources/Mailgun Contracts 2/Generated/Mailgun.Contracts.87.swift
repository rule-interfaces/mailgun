import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V2.BounceClassification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MailgunContracts2.V2.BounceClassification.Metrics.Request.Create
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBounceClassificationInternalApiMetricsResponse
        }
    }
}

extension MailgunContracts2.V2.BounceClassification.Metrics: HTTP.Interface {}

extension MailgunContracts2.V2.BounceClassification.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/bounce-classification/metrics"
        HTTP.Body.json(MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.self)
    }
}

extension MailgunContracts2.V2.BounceClassification.Metrics {
    public enum Request {}
}

extension MailgunContracts2.V2.BounceClassification.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var start: JSON?
        public var end: JSON?
        public var resolution: String?
        public var duration: String?
        public var dimensions: [MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Dimensions]?
        public var metrics: [String]?
        public var filter: MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Filter?
        public var includeSubaccounts: Bool?
        public var pagination: MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Pagination?

        public init(
            start: JSON? = nil,
            end: JSON? = nil,
            resolution: String? = nil,
            duration: String? = nil,
            dimensions: [MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Dimensions]? = nil,
            metrics: [String]? = nil,
            filter: MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Filter? = nil,
            includeSubaccounts: Bool? = nil,
            pagination: MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Pagination? = nil
        ) {
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
            self.dimensions = dimensions
            self.metrics = metrics
            self.filter = filter
            self.includeSubaccounts = includeSubaccounts
            self.pagination = pagination
        }
    }
}

extension MailgunContracts2.V2.BounceClassification.Metrics.Request.Create.Dimensions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "entity-name": .entityName
            case "domain.name": .domainName
            case "envelope.sending-ip": .envelopeSendingIp
            case "account.name": .accountName
            case "envelope.i-ip-pool-name": .envelopeIIpPoolName
            case "tags": .tags
            case "tag": .tag
            case "recipient-domain": .recipientDomain
            case "group-id": .groupId
            case "criticality": .criticality
            case "severity": .severity
            case "category": .category
            case "timestamp": .timestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .entityName: "entity-name"
        case .domainName: "domain.name"
        case .envelopeSendingIp: "envelope.sending-ip"
        case .accountName: "account.name"
        case .envelopeIIpPoolName: "envelope.i-ip-pool-name"
        case .tags: "tags"
        case .tag: "tag"
        case .recipientDomain: "recipient-domain"
        case .groupId: "group-id"
        case .criticality: "criticality"
        case .severity: "severity"
        case .category: "category"
        case .timestamp: "timestamp"
        case .other(let value): value
        }
    }
}

extension MailgunContracts2.V2.BounceClassification.Metrics.Request.Create {
    public enum Dimensions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case entityName
        case domainName
        case envelopeSendingIp
        case accountName
        case envelopeIIpPoolName
        case tags
        case tag
        case recipientDomain
        case groupId
        case criticality
        case severity
        case category
        case timestamp
        case other(String)
    }
}

extension MailgunContracts2.V2.BounceClassification.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("AND")
        public var and: [Mailgun.GithubComMailgunBounceClassificationInternalApiFilterPredicate]

        public init(and: [Mailgun.GithubComMailgunBounceClassificationInternalApiFilterPredicate]) {
            self.and = and
        }
    }
}

extension MailgunContracts2.V2.BounceClassification.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var sort: String?
        public var skip: Int64?
        public var limit: Int64?

        public init(sort: String? = nil, skip: Int64? = nil, limit: Int64? = nil) {
            self.sort = sort
            self.skip = skip
            self.limit = limit
        }
    }
}
