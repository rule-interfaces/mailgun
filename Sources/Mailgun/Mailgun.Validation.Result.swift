public import JSON

extension Mailgun.Validation {
    @frozen public enum Result: String, Hashable, Sendable, CaseIterable {
        case deliverable
        case undeliverable
        case refused = "do_not_send"
        case catchAll = "catch_all"
        case unknown
    }
}

extension Mailgun.Validation.Result: JSON.Coded {}
