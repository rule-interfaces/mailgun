import Coder
import Form
import Form_JSON
public import JSON
public import Mailgun

extension Mailgun.API.V5.Accounts.Subaccounts.Features.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("subaccount_id", String.coder),
                JSON.Member("request", Form.JSON(Mailgun.API.V5.Accounts.Subaccounts.Features.Request.Replace.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}
