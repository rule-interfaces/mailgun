public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunValidationsApiGetThresholdResp: Hashable, Sendable, JSON.Coded {
        public var triggered: Bool
        public var threshold: Int32?
        public var current: Int32?

        public init(triggered: Bool, threshold: Int32? = nil, current: Int32? = nil) {
            self.triggered = triggered
            self.threshold = threshold
            self.current = current
        }
    }
}
