public import JSON

extension Mailgun.Validation {
    @frozen public struct Result: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mailgun.Validation.Result: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mailgun.Validation.Result {
    public static var deliverable: Self { Self(rawValue: "deliverable") }

    public static var undeliverable: Self { Self(rawValue: "undeliverable") }

    public static var refused: Self { Self(rawValue: "do_not_send") }

    public static var catchAll: Self { Self(rawValue: "catch_all") }

    public static var unknown: Self { Self(rawValue: "unknown") }
}

extension Mailgun.Validation.Result: JSON.Coded {}
