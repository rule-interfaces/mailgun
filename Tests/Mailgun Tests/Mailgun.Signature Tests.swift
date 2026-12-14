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
        let code = IETF.RFC.`2104`.HMAC(.sha256).code(for: Array((timestamp + token).utf8), key: Array(key.description.utf8))
        return Mailgun.Signature(timestamp: timestamp, token: token, signature: code.map(Byte.init(bitPattern:)).hex.encoded())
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

extension Mailgun.Signature.Test.Unit {
    @Test
    func `a route forward is printed as a POST of the form and read back as the same call`() throws {
        let forwarded = Mailgun.Forwarded(
            recipient: try Email.Address("unsub-abc@pointfree.co"),
            sender: try Email.Address("person@example.com"),
            signature: Mailgun.Signature(timestamp: "1529006854", token: "t", signature: "ff")
        )
        let call = Mailgun.Route.Call.forward(forwarded)
        let request = try Mailgun.Route.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/forward")
        #expect(try Mailgun.Route.router.call(for: request) == call)
    }
}
