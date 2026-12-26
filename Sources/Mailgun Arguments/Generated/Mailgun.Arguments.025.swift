import Coder
import Form
import Form_JSON
public import JSON
public import Mailgun

extension Mailgun.API.V3.Ips.Details.All.List.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Ips.Details.All.Request.ListQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
