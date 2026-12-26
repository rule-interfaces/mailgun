import Coder
public import JSON
public import Mailgun

extension Mailgun.API.V4.Domains.Keys.Deactivate.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("authority_name", String.coder),
                JSON.Member("selector", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}
