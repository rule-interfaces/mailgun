public import JSON

extension Mailgun.Bounce {
    @frozen public struct Code: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mailgun.Bounce.Code: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mailgun.Bounce.Code: JSON.Coded {}
