public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsClientGolangFilterPredicate: Hashable, Sendable, JSON.Coded {
        public var attribute: Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate.Attribute
        public var comparator: String
        public var values: [Mailgun.GithubComMailgunAnalyticsClientGolangLabeledValue]?

        public init(attribute: Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate.Attribute, comparator: String, values: [Mailgun.GithubComMailgunAnalyticsClientGolangLabeledValue]? = nil) {
            self.attribute = attribute
            self.comparator = comparator
            self.values = values
        }
    }
}

extension Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate.Attribute {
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
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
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
        case .other(let value): value
        }
    }
}

extension Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case other(String)
    }
}
