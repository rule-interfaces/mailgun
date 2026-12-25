public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunValidationsApiGetThresholdResp: Hashable, Sendable, JSON.Coded {
        public var triggered: Bool
        public var threshold: Int64?
        public var current: Int64?

        public init(triggered: Bool, threshold: Int64? = nil, current: Int64? = nil) {
            self.triggered = triggered
            self.threshold = threshold
            self.current = current
        }
    }
}
