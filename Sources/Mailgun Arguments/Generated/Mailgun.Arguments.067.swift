import Coder
import Form
import Form_JSON
public import JSON
public import Mailgun

extension Mailgun.API.V3.Forwards.GetId.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("id", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V3.Forwards.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("id", String.coder),
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Forwards.Request.ReplaceQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Forwards.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("id", String.coder),
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Forwards.Request.DeleteQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Forwards.GetQuery.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Forwards.Request.GetQuery.fields))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V3.Forwards.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Forwards.Request.CreateQuery.fields))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
