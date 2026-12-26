import Coder
public import JSON
public import Mailgun

extension Mailgun.API.V2.BounceClassification.Metrics.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("request", Mailgun.API.V2.BounceClassification.Metrics.Request.Create.coder, absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
