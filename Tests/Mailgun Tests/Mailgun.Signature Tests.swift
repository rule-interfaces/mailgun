import Byte
import Email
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

extension Mailgun.Forwarding {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Mailgun.Forwarding.Test.Unit {
    static func forwarded() throws -> Mailgun.Forwarded {
        Mailgun.Forwarded(
            recipient: try Email.Address("unsubscribe-1@example.com"),
            sender: try Email.Address("person@example.com"),
            subject: "Unsubscribe",
            signature: Mailgun.Signature(timestamp: "1529006854", token: "t", signature: "ff")
        )
    }

    @Test
    func `a forward is a POST of the form and reads back as the same call`() throws {
        let call = Mailgun.Forwarding.Call.forward(try Self.forwarded())
        let request = try Mailgun.Forwarding.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/forward")
        #expect(
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                == "recipient=unsubscribe-1%40example.com&sender=person%40example.com&subject=Unsubscribe&timestamp=1529006854&token=t&signature=ff"
        )
        #expect(try Mailgun.Forwarding.router.call(for: request) == call)
    }

    @Test
    func `the form Mailgun posts reads its recipient, sender and signature, and leaves the fields it does not model`() throws {
        var request = try Mailgun.Forwarding.router.request(for: .forward(try Self.forwarded()))
        let posted =
            "Content-Type=multipart%2Falternative&Date=Fri%2C+21+Oct+2011+11%3A02%3A55+GMT&From=Person+%3Cperson%40example.com%3E"
            + "&attachment-count=0&body-plain=&message-headers=%5B%5D&recipient=unsubscribe-1%40example.com"
            + "&sender=person%40example.com&signature=ff&subject=Unsubscribe&timestamp=1529006854&token=t"
        request.content = posted.utf8.map(Byte.init(bitPattern:))

        guard case .forward(let forwarded) = try Mailgun.Forwarding.router.call(for: request) else {
            Issue.record("not a forward")
            return
        }
        #expect(forwarded.recipient == (try Email.Address("unsubscribe-1@example.com")))
        #expect(forwarded.sender == (try Email.Address("person@example.com")))
        #expect(forwarded.text?.isEmpty == true)
        #expect(forwarded.signature == Mailgun.Signature(timestamp: "1529006854", token: "t", signature: "ff"))
    }
}
