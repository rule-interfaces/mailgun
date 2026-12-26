public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiIpPoolsListIPAssignment: Hashable, Sendable, JSON.Coded {
        public var linkedAt: String

        public init(linkedAt: String) {
            self.linkedAt = linkedAt
        }
    }
}
