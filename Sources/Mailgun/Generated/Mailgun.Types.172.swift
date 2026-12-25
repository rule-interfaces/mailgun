public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsInternalModelCheckersCheckFilter: Hashable, Sendable, JSON.Coded {
        public var dimension: String
        public var comparator: String
        public var values: [String]

        public init(dimension: String, comparator: String, values: [String]) {
            self.dimension = dimension
            self.comparator = comparator
            self.values = values
        }
    }
}
