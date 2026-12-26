public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBounceClassificationInternalApiMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var start: String
        public var end: String
        public var resolution: String
        public var pagination: Mailgun.GithubComMailgunBounceClassificationInternalApiPaginationResp
        public var items: [Mailgun.GithubComMailgunBounceClassificationEntitiesMetricsItem?]
        public var duration: String?
        public var dimensions: [Mailgun.GithubComMailgunBounceClassificationInternalApiMetricsResponse.Dimensions]?

        public init(
            start: String,
            end: String,
            resolution: String,
            pagination: Mailgun.GithubComMailgunBounceClassificationInternalApiPaginationResp,
            items: [Mailgun.GithubComMailgunBounceClassificationEntitiesMetricsItem?],
            duration: String? = nil,
            dimensions: [Mailgun.GithubComMailgunBounceClassificationInternalApiMetricsResponse.Dimensions]? = nil
        ) {
            self.start = start
            self.end = end
            self.resolution = resolution
            self.pagination = pagination
            self.items = items
            self.duration = duration
            self.dimensions = dimensions
        }
    }
}

extension Mailgun.GithubComMailgunBounceClassificationInternalApiMetricsResponse.Dimensions {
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

extension Mailgun.GithubComMailgunBounceClassificationInternalApiMetricsResponse {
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
