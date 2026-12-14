public import Form
public import JSON

extension Mailgun.Message {
    @frozen public enum Clicks: String, Hashable, Sendable, CaseIterable {
        case enabled = "yes"
        case disabled = "no"
        case html = "htmlonly"
    }
}

extension Mailgun.Message.Clicks: LosslessStringConvertible {
    public init?(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Mailgun.Message.Clicks: JSON.Coded, Form.Coded {}
