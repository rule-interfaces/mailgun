public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunPendulumDkimDNSRecord: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var identifier: String
        public var value: String
        public var comment: String

        public init(name: String, type: String, identifier: String, value: String, comment: String) {
            self.name = name
            self.type = type
            self.identifier = identifier
            self.value = value
            self.comment = comment
        }
    }
}
