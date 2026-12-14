public import JSON

extension Mailgun.Validation {
    @frozen public enum Risk: String, Hashable, Sendable, CaseIterable {
        case high
        case medium
        case low
        case unknown
    }
}

extension Mailgun.Validation.Risk: JSON.Coded {}
