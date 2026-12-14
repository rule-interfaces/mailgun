import Byte
import Email
import HTTP
import HTTP_Router
import IETF_RFC_2104
import IETF_RFC_4648
import Mailgun
import Testing

extension Mailgun.Signature {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Mailgun.Signature.Test.Unit {
    static let key: Mailgun.Signature.Key = "key-signing"

    static func signed(timestamp: String, token: String) -> Mailgun.Signature {
        let code = IETF.RFC.`2104`.HMAC(.sha256).code(for: Array((timestamp + token).utf8), key: Array(key.rawValue.utf8))
        let hex: [ASCII.Code] = IETF.RFC.`4648`.Base16.encode(code.map(Byte.init(bitPattern:)), case: .lower)
        return Mailgun.Signature(timestamp: timestamp, token: token, signature: String(decoding: hex.map(\.underlying), as: UTF8.self))
    }

    @Test
    func `a signature made with the key verifies`() {
        #expect(Self.signed(timestamp: "1529006854", token: "a8ce0edb2dd8301dee6c2405235584e45aa91d1e9f979f3de0").verify(key: Self.key))
    }

    @Test
    func `a changed token, another key or a signature that is not hex does not verify`() {
        var signature = Self.signed(timestamp: "1529006854", token: "token")
        #expect(!signature.verify(key: "another"))
        signature.token = "changed"
        #expect(!signature.verify(key: Self.key))
        signature.signature = "not hex"
        #expect(!signature.verify(key: Self.key))
    }

    @Test
    func `a forwarded message reads its recipient, sender and signature from the form`() throws {
        let body = "recipient=unsub-abc%40pointfree.co&sender=person%40example.com&subject=Unsubscribe&body-plain=&timestamp=1529006854&token=t&signature=ff"
        var bytes = body.utf8.map(Byte.init(bitPattern:))

        let forwarded = try Mailgun.Forwarded.Form().parse(&bytes)

        #expect(forwarded.recipient == (try Email.Address("unsub-abc@pointfree.co")))
        #expect(forwarded.sender == (try Email.Address("person@example.com")))
        #expect(forwarded.subject == "Unsubscribe")
        #expect(forwarded.signature == Mailgun.Signature(timestamp: "1529006854", token: "t", signature: "ff"))
    }
}
