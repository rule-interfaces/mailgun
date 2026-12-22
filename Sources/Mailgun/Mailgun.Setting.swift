public import Form
public import JSON

extension Mailgun {
    @frozen public enum Setting: String, Hashable, Sendable, CaseIterable {
        case enabled = "yes"
        case disabled = "no"
    }
}

extension Mailgun.Setting: JSON.Coded, Form.Coded {}
