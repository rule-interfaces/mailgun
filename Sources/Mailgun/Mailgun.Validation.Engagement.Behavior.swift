public import JSON

extension Mailgun.Validation.Engagement {
    @frozen public struct Behavior: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mailgun.Validation.Engagement.Behavior: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mailgun.Validation.Engagement.Behavior: JSON.Coded {}
