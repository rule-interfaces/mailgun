import Coder
import Form
import Form_JSON
import HTTP
import HTTP_Router_Arguments
public import JSON
public import Mailgun

extension Mailgun.API.V3.Ips.List.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Ips.RequestValues.ListQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V3.Ips.Get.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("ip", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V3.Ips.IpBand.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("addr", String.coder),
                JSON.Member("request", HTTP.Body.Multipart.Arguments(Mailgun.API.V3.Ips.RequestValues.IpBand.self))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}
