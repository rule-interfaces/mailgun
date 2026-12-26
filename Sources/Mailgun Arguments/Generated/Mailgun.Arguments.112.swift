import Coder
public import JSON
public import Mailgun

extension Mailgun.API.V1.Alerts.Webhooks.Test.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("request", Mailgun.API.V1.Alerts.Webhooks.Test.Request.Create.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
