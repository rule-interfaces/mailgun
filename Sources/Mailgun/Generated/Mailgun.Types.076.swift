public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validation: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var isDisposableAddress: Bool
        public var isRoleAddress: Bool
        public var reason: [String]
        public var result: String
        public var risk: String
        public var didYouMean: String?
        public var engagement: Mailgun.Engagement?
        public var rootAddress: String?
        public var lastSeen: Int64?

        public init(
            address: String,
            isDisposableAddress: Bool,
            isRoleAddress: Bool,
            reason: [String],
            result: String,
            risk: String,
            didYouMean: String? = nil,
            engagement: Mailgun.Engagement? = nil,
            rootAddress: String? = nil,
            lastSeen: Int64? = nil
        ) {
            self.address = address
            self.isDisposableAddress = isDisposableAddress
            self.isRoleAddress = isRoleAddress
            self.reason = reason
            self.result = result
            self.risk = risk
            self.didYouMean = didYouMean
            self.engagement = engagement
            self.rootAddress = rootAddress
            self.lastSeen = lastSeen
        }
    }
}
