extension Mailgun.Signature {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case mismatch
        case stale
    }
}
