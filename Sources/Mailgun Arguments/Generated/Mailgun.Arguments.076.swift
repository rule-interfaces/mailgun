import Coder
import Form
import Form_JSON
public import JSON
public import Mailgun

extension Mailgun.API.V4.Domains.Webhooks.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain", String.coder),
                JSON.Member("request", Form.JSON(Mailgun.API.V4.Domains.Webhooks.Request.Create.fields))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V4.Domains.Webhooks.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain", String.coder),
                JSON.Member("request", Form.JSON(Mailgun.API.V4.Domains.Webhooks.Request.Replace.fields))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V4.Domains.Webhooks.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain", String.coder),
                JSON.Member("query", Form.JSON(Mailgun.API.V4.Domains.Webhooks.Request.DeleteQuery.fields))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}
