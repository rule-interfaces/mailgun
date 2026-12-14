public import JSON

extension Mailgun.Message {
    @frozen public enum Clicks: String, Hashable, Sendable, CaseIterable {
        case yes
        case no
        case html = "htmlonly"
    }
}

extension Mailgun.Message.Clicks: CustomStringConvertible {
    public var description: String { rawValue }
}

extension Mailgun.Message.Clicks: JSON.Coded {}
