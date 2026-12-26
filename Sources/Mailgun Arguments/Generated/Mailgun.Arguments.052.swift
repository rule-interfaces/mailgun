import Coder
import Form
import Form_JSON
public import JSON
public import Mailgun

extension Mailgun.API.V3.Complaints.Get.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("address", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Complaints.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("address", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Complaints.List.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("query", Form.JSON(Mailgun.API.V3.Complaints.Request.ListQuery.fields), absent: .init())
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Complaints.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder),
                JSON.Member("request", JSON.Array(Mailgun.Complaint.coder))
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V3.Complaints.Clear.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("domain_name", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
