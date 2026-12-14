#if HTTPClient
    public import Mailgun

    extension Mailgun.Key {
        @frozen public struct Error: Swift.Error, Hashable, Sendable {
            public init() {}
        }
    }
#endif
