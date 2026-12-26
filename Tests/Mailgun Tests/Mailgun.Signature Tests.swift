import Byte
import Email
import IETF_RFC_2104
import IETF_RFC_4648
import Mailgun
import Testing

@Suite
struct `Mailgun.Signature Tests` {}

extension `Mailgun.Signature Tests` {
    static let key: Mailgun.Signature.Key = "key-signing"

    static func signed(timestamp: Mailgun.Signature.Timestamp, token: String) -> Mailgun.Signature {
        let code = IETF.RFC.`2104`.HMAC(.sha256).code(for: Array((timestamp.description + token).utf8), key: Array(key.description.utf8))
        return Mailgun.Signature(timestamp: timestamp, token: token, signature: code.map(Byte.init(bitPattern:)).hex.encoded(case: .lower))
    }

    @Test
    func `a signature made with the key verifies within five minutes`() throws {
        try Self.signed(timestamp: "1529006854", token: "a8ce0edb2dd8301dee6c2405235584e45aa91d1e9f979f3de0").verify(key: Self.key, at: 1_529_007_000)
    }

    @Test
    func `a changed token, another key or a signature that is not hex does not verify`() {
        var signature = Self.signed(timestamp: "1529006854", token: "token")
        #expect(throws: Mailgun.Signature.Failure.mismatch) { try signature.verify(key: "another", at: 1_529_006_854) }
        signature.token = "changed"
        #expect(throws: Mailgun.Signature.Failure.mismatch) { try signature.verify(key: Self.key, at: 1_529_006_854) }
        signature.signature = "not hex"
        #expect(throws: Mailgun.Signature.Failure.mismatch) { try signature.verify(key: Self.key, at: 1_529_006_854) }
    }

    @Test
    func `a signature older than the tolerance is stale`() {
        #expect(throws: Mailgun.Signature.Failure.stale) {
            try Self.signed(timestamp: "1529006854", token: "token").verify(key: Self.key, at: 1_529_006_854 + 301)
        }
    }
}
