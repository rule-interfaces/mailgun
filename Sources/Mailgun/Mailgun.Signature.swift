import Coder_Macros
import IETF_RFC_2104
import IETF_RFC_4648
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded
    @frozen public struct Signature: JSON.Coded, Hashable, Sendable {
        public var timestamp: Mailgun.Signature.Timestamp
        public var token: String
        public var signature: String

        public init(timestamp: Mailgun.Signature.Timestamp, token: String, signature: String) {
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
            IETF.RFC.`2104`.HMAC(.sha256).verify(code.map(\.bitPattern), for: Array((timestamp.description + token).utf8), key: Array(key.description.utf8))
        else { throw .mismatch }
        guard let sent = Int64(timestamp.description), abs(seconds - sent) <= tolerance else { throw .stale }
    }
}
