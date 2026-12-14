import Coder_Macros
import IETF_RFC_2104
import IETF_RFC_4648
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded
    @frozen public struct Signature: JSON.Coded, Hashable, Sendable {
        public var timestamp: String
        public var token: String
        public var signature: String

        public init(timestamp: String, token: String, signature: String) {
            self.timestamp = timestamp
            self.token = token
            self.signature = signature
        }
    }
}

extension Mailgun.Signature {
    public func verify(key: Mailgun.Signature.Key) -> Bool {
        guard let code = IETF.RFC.`4648`.Base16.decode(signature, prefix: .rejected), code.count == 32 else { return false }
        return IETF.RFC.`2104`.HMAC(.sha256).verify(
            code.map(\.bitPattern),
            for: Array((timestamp + token).utf8),
            key: Array(key.rawValue.utf8)
        )
    }
}
