public import IETF_RFC_9110

extension Mailgun {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Mailgun.Error?, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
