public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsApiHitListItem: Hashable, Sendable, JSON.Coded {
        public var updatedAt: String
        public var expiresAt: String
        public var createdAt: String
        public var latestValue: String
        public var name: String
        public var id: String
        public var metric: Mailgun.GithubComMailgunThresholdsApiHitListItem.Metric
        public var comparator: String
        public var limit: String
        public var triggered: Bool
        public var parentAccountId: String?
        public var subaccountId: String?
        public var dimension: Mailgun.GithubComMailgunThresholdsApiHitListItem.Dimension?
        public var dimensionValue: String?
        public var warningPercent: Double?
        public var warningLevel: Int64?

        public init(
            updatedAt: String,
            expiresAt: String,
            createdAt: String,
            latestValue: String,
            name: String,
            id: String,
            metric: Mailgun.GithubComMailgunThresholdsApiHitListItem.Metric,
            comparator: String,
            limit: String,
            triggered: Bool,
            parentAccountId: String? = nil,
            subaccountId: String? = nil,
            dimension: Mailgun.GithubComMailgunThresholdsApiHitListItem.Dimension? = nil,
            dimensionValue: String? = nil,
            warningPercent: Double? = nil,
            warningLevel: Int64? = nil
        ) {
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.latestValue = latestValue
            self.name = name
            self.id = id
            self.metric = metric
            self.comparator = comparator
            self.limit = limit
            self.triggered = triggered
            self.parentAccountId = parentAccountId
            self.subaccountId = subaccountId
            self.dimension = dimension
            self.dimensionValue = dimensionValue
            self.warningPercent = warningPercent
            self.warningLevel = warningLevel
        }
    }
}

extension Mailgun.GithubComMailgunThresholdsApiHitListItem {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case hardBounceRate
        case temporaryFailRate
        case deliveredRate
        case complainedRate
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "hard_bounce_rate": .hardBounceRate
                case "temporary_fail_rate": .temporaryFailRate
                case "delivered_rate": .deliveredRate
                case "complained_rate": .complainedRate
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .hardBounceRate: "hard_bounce_rate"
            case .temporaryFailRate: "temporary_fail_rate"
            case .deliveredRate: "delivered_rate"
            case .complainedRate: "complained_rate"
            case .other(let value): value
            }
        }
    }
}

extension Mailgun.GithubComMailgunThresholdsApiHitListItem {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case domain
        case ip
        case ipPool
        case recipientProvider
        case subaccount
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "domain": .domain
                case "ip": .ip
                case "ip_pool": .ipPool
                case "recipient_provider": .recipientProvider
                case "subaccount": .subaccount
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .domain: "domain"
            case .ip: "ip"
            case .ipPool: "ip_pool"
            case .recipientProvider: "recipient_provider"
            case .subaccount: "subaccount"
            case .other(let value): value
            }
        }
    }
}
