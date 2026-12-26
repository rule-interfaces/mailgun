import Coder
public import JSON
public import Mailgun

extension Mailgun.API.V3.Templates.Copy.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("template_name", String.coder),
                JSON.Member("request", Mailgun.API.V3.Templates.Copy.Request.Replace.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((((), values.0), values.1), values.2)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.0.1, value.parameters.0.1, value.parameters.1) }
        )
    }
}
