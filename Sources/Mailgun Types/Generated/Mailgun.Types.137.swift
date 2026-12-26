public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiIpPoolsListDIPPDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var ips: [String]
        public var metadata: Mailgun.GithubComMailgunTowerApiIpPoolsListDIPPDetailsResponse.Metadata
        public var isInherited: Bool
        public var isLinked: Bool
        public var name: String
        public var poolId: String

        public init(
            description: String,
            ips: [String],
            metadata: Mailgun.GithubComMailgunTowerApiIpPoolsListDIPPDetailsResponse.Metadata,
            isInherited: Bool,
            isLinked: Bool,
            name: String,
            poolId: String
        ) {
            self.description = description
            self.ips = ips
            self.metadata = metadata
            self.isInherited = isInherited
            self.isLinked = isLinked
            self.name = name
            self.poolId = poolId
        }
    }
}

extension Mailgun.GithubComMailgunTowerApiIpPoolsListDIPPDetailsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var assignments: [String: Mailgun.GithubComMailgunTowerApiIpPoolsListIPAssignment]

        public init(assignments: [String: Mailgun.GithubComMailgunTowerApiIpPoolsListIPAssignment]) {
            self.assignments = assignments
        }
    }
}
