import Coder_Macros
import IETF_RFC_2104
import IETF_RFC_4648
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded
    @frozen public struct Signature: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next raw concept
        // REASON: Mailgun signs the timestamp's decimal text as it sends it, so the text is kept as sent (https://documentation.mailgun.com/docs/mailgun/user-manual/webhooks/securing-webhooks).
        public var timestamp: String
        public var token: String
        public var signature: String

        // swift-linter:disable:next raw concept
        // REASON: Mailgun signs the timestamp's decimal text as it sends it, so the text is kept as sent (https://documentation.mailgun.com/docs/mailgun/user-manual/webhooks/securing-webhooks).
        public init(timestamp: String, token: String, signature: String) {
            self.timestamp = timestamp
            self.token = token
            self.signature = signature
        }
    }
}

extension Mailgun.Signature {
    public func verify(key: Mailgun.Signature.Key, at seconds: Int64, tolerance: Int64 = 300) throws(Mailgun.Signature.Failure) {
        guard
            let code = IETF.RFC.`4648`.Base16.decode(signature, prefix: .rejected),
            code.count == 32,
            IETF.RFC.`2104`.HMAC(.sha256).verify(code.map(\.bitPattern), for: Array((timestamp + token).utf8), key: Array(key.description.utf8))
        else { throw .mismatch }
        guard let sent = Int64(timestamp), abs(seconds - sent) <= tolerance else { throw .stale }
    }
}
