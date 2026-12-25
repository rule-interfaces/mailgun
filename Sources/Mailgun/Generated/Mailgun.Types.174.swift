public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBounceClassificationInternalApiLabeledValue: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String

        public init(label: String, value: String) {
            self.label = label
            self.value = value
        }
    }
}
