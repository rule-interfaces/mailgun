import Coder
import Form
import Form_JSON
public import JSON
public import Mailgun

extension Mailgun.API.V5.Sandbox.AuthRecipients.Get.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(),
            forward: { (_: Void) throws(JSON.Error) in Self(parameters: ()) },
            backward: { (_: borrowing Self) throws(JSON.Error) in () }
        )
    }
}

extension Mailgun.API.V5.Sandbox.AuthRecipients.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("query", Form.JSON(Mailgun.API.V5.Sandbox.AuthRecipients.Request.CreateQuery.fields))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V5.Sandbox.AuthRecipients.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("email", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
