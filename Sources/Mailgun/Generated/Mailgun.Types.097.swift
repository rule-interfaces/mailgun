public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsApiSendAlertItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var name: String
        public var metric: String
        public var comparator: String
        public var limit: String
        public var dimension: String
        public var lastChecked: String?
        public var updatedAt: String?
        public var description: String?
        public var accountGroup: String?
        public var subaccountId: String?
        public var parentAccountId: String?
        public var id: String?
        public var period: String?
        public var alertChannels: [Mailgun.GithubComMailgunThresholdsApiSendAlertItem.AlertChannels]?
        public var filters: [Mailgun.GithubComMailgunThresholdsApiFilter]?

        public init(
            createdAt: String,
            name: String,
            metric: String,
            comparator: String,
            limit: String,
            dimension: String,
            lastChecked: String? = nil,
            updatedAt: String? = nil,
            description: String? = nil,
            accountGroup: String? = nil,
            subaccountId: String? = nil,
            parentAccountId: String? = nil,
            id: String? = nil,
            period: String? = nil,
            alertChannels: [Mailgun.GithubComMailgunThresholdsApiSendAlertItem.AlertChannels]? = nil,
            filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
        ) {
            self.createdAt = createdAt
            self.name = name
            self.metric = metric
            self.comparator = comparator
            self.limit = limit
            self.dimension = dimension
            self.lastChecked = lastChecked
            self.updatedAt = updatedAt
            self.description = description
            self.accountGroup = accountGroup
            self.subaccountId = subaccountId
            self.parentAccountId = parentAccountId
            self.id = id
            self.period = period
            self.alertChannels = alertChannels
            self.filters = filters
        }
    }
}

extension Mailgun.GithubComMailgunThresholdsApiSendAlertItem {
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
