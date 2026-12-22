public import Form
public import JSON

extension Mailgun.Message {
    @frozen public enum Clicks: String, Hashable, Sendable, CaseIterable {
        case enabled = "yes"
        case disabled = "no"
        case html = "htmlonly"
    }
}

extension Mailgun.Message.Clicks: JSON.Coded, Form.Coded {}
