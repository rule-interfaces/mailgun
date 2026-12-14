public import Interface_Test_Support
public import Mailgun

extension Mailgun.Unsubscribes {
    public static func holding(_ added: Interface::Interface.Recording<Mailgun.Unsubscribe>) -> Self {
        Self(add: { input throws(Mailgun.Failure) in
            guard !input.unsubscribes.isEmpty else { throw .refused(.badRequest) }
            for unsubscribe in input.unsubscribes {
                added.record(unsubscribe)
            }
        })
    }
}
