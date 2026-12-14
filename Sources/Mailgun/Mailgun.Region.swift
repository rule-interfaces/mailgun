extension Mailgun {
    @frozen public enum Region: Hashable, Sendable, CaseIterable {
        case us
        case eu
    }
}
