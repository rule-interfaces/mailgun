public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailingListResponse: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var name: String?
        public var description: String?
        public var accessLevel: String?
        public var replyPreference: String?
        public var createdAt: String?
        public var membersCount: Int64?

        public init(
            address: String? = nil,
            name: String? = nil,
            description: String? = nil,
            accessLevel: String? = nil,
            replyPreference: String? = nil,
            createdAt: String? = nil,
            membersCount: Int64? = nil
        ) {
            self.address = address
            self.name = name
            self.description = description
            self.accessLevel = accessLevel
            self.replyPreference = replyPreference
            self.createdAt = createdAt
            self.membersCount = membersCount
        }
    }
}
