public import Form
public import JSON

extension Mailgun.Suppressions {
    @frozen public struct Pivot: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mailgun.Suppressions.Pivot {
    public static var first: Self { Self(rawValue: "first") }

    public static var last: Self { Self(rawValue: "last") }

    public static var next: Self { Self(rawValue: "next") }

    public static var previous: Self { Self(rawValue: "previous") }
}

extension Mailgun.Suppressions.Pivot: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Mailgun.Suppressions.Pivot: JSON.Coded, Form.Coded {}
