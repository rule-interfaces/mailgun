public import Interface_Test_Support
public import Mailgun

extension Mailgun.API {
    public static func holding(
        sent: Interface::Interface.Recording<Mailgun.Message> = .init(),
        unsubscribed: Interface::Interface.Recording<Mailgun.Unsubscribe> = .init(),
        validations: [Mailgun.Validation] = []
    ) -> Self {
        Self(
            messages: .holding(sent),
            unsubscribes: .holding(unsubscribed),
            validations: .holding(validations)
        )
    }

    public static func served(_ api: Mailgun.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
