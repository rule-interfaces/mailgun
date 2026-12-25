public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsClientGolangDimension: Hashable, Sendable, JSON.Coded {
        public var dimension: String
        public var value: String
        public var displayValue: String

        public init(dimension: String, value: String, displayValue: String) {
            self.dimension = dimension
            self.value = value
            self.displayValue = displayValue
        }
    }
}
