public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsInternalApiListTrackerListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker]
        public var total: Int64

        public init(items: [Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker], total: Int64) {
            self.items = items
            self.total = total
        }
    }
}
