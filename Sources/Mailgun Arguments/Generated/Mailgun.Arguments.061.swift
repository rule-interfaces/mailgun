import Coder
import Form
import Form_JSON
import HTTP
import HTTP_Router_Arguments
public import JSON
public import Mailgun

extension Mailgun.API.V3.Lists.List.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Lists.Request.ListQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V3.Lists.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("request", HTTP.Body.Multipart.Arguments(Mailgun.API.V3.Lists.Request.Create.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V3.Lists.MembersJson.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_address", String.coder),
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Lists.Request.MembersJsonQuery.fields))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Lists.MembersCsv.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_address", String.coder),
                JSON.Member("request", HTTP.Body.Multipart.Arguments(Mailgun.API.V3.Lists.Request.MembersCsv.self), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Lists.Get.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_address", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V3.Lists.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_address", String.coder),
                JSON.Member("request", HTTP.Body.Multipart.Arguments(Mailgun.API.V3.Lists.Request.Replace.self), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Lists.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_address", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
