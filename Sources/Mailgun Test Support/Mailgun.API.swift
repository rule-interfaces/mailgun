public import Interface_Test_Support
public import Mailgun

extension Mailgun.API {
    public static func holding(
        sent: Interface::Interface.Recording<Mailgun.Message> = .init(),
        unsubscribes: [Mailgun.Unsubscribe] = [],
        bounces: [Mailgun.Bounce] = [],
        complaints: [Mailgun.Complaint] = [],
        validations: [Mailgun.Validation] = []
    ) -> Self {
        Self(
            messages: .holding(sent),
            suppressions: Mailgun.Suppressions.API(
                unsubscribes: .holding(unsubscribes),
                bounces: .holding(bounces),
                complaints: .holding(complaints)
            ),
            validations: .holding(validations)
        )
    }

    public static func served(_ api: Mailgun.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
