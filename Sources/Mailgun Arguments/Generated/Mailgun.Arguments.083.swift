import Coder
public import JSON
public import Mailgun

extension Mailgun.API.V4.Templates.Copy.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("template_name", String.coder),
                JSON.Member("request", Mailgun.API.V4.Templates.Copy.Request.Replace.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}
