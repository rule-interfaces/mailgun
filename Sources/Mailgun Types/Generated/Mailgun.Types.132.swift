public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsClientGolangRecord: Hashable, Sendable, JSON.Coded {
        public var isActive: Bool
        public var cached: [String]
        public var recordType: String
        public var valid: String
        public var value: String
        public var name: String?
        public var priority: String?

        public init(isActive: Bool, cached: [String], recordType: String, valid: String, value: String, name: String? = nil, priority: String? = nil) {
            self.isActive = isActive
            self.cached = cached
            self.recordType = recordType
            self.valid = valid
            self.value = value
            self.name = name
            self.priority = priority
        }
    }
}
