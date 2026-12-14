public import Interface_Test_Support
public import Mailgun

extension Mailgun.Messages {
    public static func holding(_ sent: Interface::Interface.Recording<Mailgun.Message>) -> Self {
        Self(send: { input throws(Mailgun.Failure) in
            guard input.message.text != nil || input.message.html != nil else {
                throw .refused(Mailgun.Error(message: "Need at least one of 'text', 'html' or 'template' parameters specified"), .badRequest)
            }
            sent.record(input.message)
            return Mailgun.Message.Queued(
                id: Mailgun.Message.ID(rawValue: "<\(sent.calls.count)@\(input.domain.name)>"),
                message: "Queued. Thank you."
            )
        })
    }
}
