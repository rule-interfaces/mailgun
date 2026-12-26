public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsApiSendAlertItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var metric: String
        public var comparator: String
        public var limit: String
        public var dimension: String
        public var lastChecked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var accountGroup: String?
        public var subaccountId: String?
        public var parentAccountId: String?
        public var id: String?
        public var period: String?
        public var alertChannels: [Mailgun.GithubComMailgunThresholdsApiSendAlertItem.AlertChannels]?
        public var filters: [Mailgun.GithubComMailgunThresholdsApiFilter]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            metric: String,
            comparator: String,
            limit: String,
            dimension: String,
            lastChecked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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

extension Mailgun.GithubComMailgunThresholdsApiSendAlertItem.AlertChannels {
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

extension Mailgun.GithubComMailgunThresholdsApiSendAlertItem {
    public enum AlertChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case slack
        case webhook
        case other(String)
    }
}
