import Byte
import Email
import IETF_RFC_2104
import IETF_RFC_4648
import Mailgun
import Testing

@Suite
struct `Mailgun.Forwarding Tests` {}

extension `Mailgun.Forwarding Tests` {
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
