public import JSON

extension Mailgun.Signature {
    @frozen public struct Timestamp: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Mailgun.Signature.Timestamp: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Mailgun.Signature.Timestamp: CustomStringConvertible {
    public var description: String { rawValue }
}

extension Mailgun.Signature.Timestamp: JSON.Coded {}
