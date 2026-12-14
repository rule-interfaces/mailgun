public import JSON

extension Mailgun.Validation {
    @frozen public struct Risk: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mailgun.Validation.Risk: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mailgun.Validation.Risk {
    public static var high: Self { Self(rawValue: "high") }

    public static var medium: Self { Self(rawValue: "medium") }

    public static var low: Self { Self(rawValue: "low") }

    public static var unknown: Self { Self(rawValue: "unknown") }
}

extension Mailgun.Validation.Risk: JSON.Coded {}
