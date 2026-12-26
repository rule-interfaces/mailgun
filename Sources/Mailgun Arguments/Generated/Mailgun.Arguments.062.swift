import Coder
import Form
import Form_JSON
public import JSON
public import Mailgun

extension Mailgun.API.V3.Templates.Versions.Copy.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("template_name", String.coder),
                JSON.Member("version_name", String.coder),
                JSON.Member("new_version_name", String.coder),
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Templates.Versions.Copy.Request.ReplaceQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((((((), values.0), values.1), values.2), values.3), values.4)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.0.0.0.1, value.parameters.0.0.0.1, value.parameters.0.0.1, value.parameters.0.1, value.parameters.1) }
        )
    }
}
