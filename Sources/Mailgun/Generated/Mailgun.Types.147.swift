public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunValidationsValidationAddressParts: Hashable, Sendable, JSON.Coded {
        public var displayName: JSON
        public var domain: JSON
        public var localPart: JSON

        public init(displayName: JSON, domain: JSON, localPart: JSON) {
            self.displayName = displayName
            self.domain = domain
            self.localPart = localPart
        }
    }
}
