public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBounceClassificationInternalApiFilterPredicate: Hashable, Sendable, JSON.Coded {
        public var attribute: Mailgun.GithubComMailgunBounceClassificationInternalApiFilterPredicate.Attribute
        public var comparator: String
        public var values: [Mailgun.GithubComMailgunBounceClassificationInternalApiLabeledValue]?

        public init(
            attribute: Mailgun.GithubComMailgunBounceClassificationInternalApiFilterPredicate.Attribute,
            comparator: String,
            values: [Mailgun.GithubComMailgunBounceClassificationInternalApiLabeledValue]? = nil
        ) {
            self.attribute = attribute
            self.comparator = comparator
            self.values = values
        }
    }
}

extension Mailgun.GithubComMailgunBounceClassificationInternalApiFilterPredicate.Attribute {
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
        case .other(let value): value
        }
    }
}

extension Mailgun.GithubComMailgunBounceClassificationInternalApiFilterPredicate {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case other(String)
    }
}
