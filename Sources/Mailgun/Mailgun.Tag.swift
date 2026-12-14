public import Form
public import JSON

extension Mailgun {
    @frozen public struct Tag: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mailgun.Tag: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mailgun.Tag: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Mailgun.Tag {
    public static var all: Self { "*" }
}

extension Mailgun.Tag: JSON.Coded, Form.Coded {}
