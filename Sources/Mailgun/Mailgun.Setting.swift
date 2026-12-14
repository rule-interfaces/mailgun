public import Form
public import JSON

extension Mailgun {
    @frozen public enum Setting: String, Hashable, Sendable, CaseIterable {
        case enabled = "yes"
        case disabled = "no"
    }
}

extension Mailgun.Setting: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Mailgun.Setting: JSON.Coded, Form.Coded {}
