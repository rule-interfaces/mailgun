public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAccountsApiSubaccount: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var status: Mailgun.GithubComMailgunAccountsApiSubaccount.Status?
        public var features: JSON?

        public init(
            id: String? = nil,
            name: String? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            status: Mailgun.GithubComMailgunAccountsApiSubaccount.Status? = nil,
            features: JSON? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.features = features
        }
    }
}

extension Mailgun.GithubComMailgunAccountsApiSubaccount.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Mailgun.GithubComMailgunAccountsApiSubaccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case open
        case closed
        case other(String)
    }
}
