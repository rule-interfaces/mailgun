import Coder
import HTTP
import HTTP_Router_Arguments
public import JSON
public import Mailgun

extension Mailgun.API.V4.Address.Validate.Bulk.GetListId.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_id", String.coder),
                JSON.Member("headers", HTTP.Header.Arguments(Mailgun.API.V4.Address.Validate.Bulk.Request.GetListIdHeaders.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_id", String.coder),
                JSON.Member("headers", HTTP.Header.Arguments(Mailgun.API.V4.Address.Validate.Bulk.Request.DeleteHeaders.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.OptionsListId.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("list_id", String.coder),
                JSON.Member("headers", HTTP.Header.Arguments(Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.GetHeaders.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("headers", HTTP.Header.Arguments(Mailgun.API.V4.Address.Validate.Bulk.Request.GetHeaders.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.OptionsHeaders.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("headers", HTTP.Header.Arguments(Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsHeaders.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
