import Coder
public import JSON
public import Mailgun

extension Mailgun.API.V2.Thresholds.Limits.Get.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(),
            forward: { (_: Void) throws(JSON.Error) in Self(parameters: ()) },
            backward: { (_: borrowing Self) throws(JSON.Error) in () }
        )
    }
}

extension Mailgun.API.V2.Thresholds.Limits.Create.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("request", Mailgun.API.V2.Thresholds.Limits.Request.Create.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V2.Thresholds.Limits.GetMetric.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("metric", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}

extension Mailgun.API.V2.Thresholds.Limits.Replace.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("metric", String.coder),
                JSON.Member("request", Mailgun.API.V2.Thresholds.Limits.Request.Replace.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: (((), values.0), values.1)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in (value.parameters.0.1, value.parameters.1) }
        )
    }
}

extension Mailgun.API.V2.Thresholds.Limits.Delete.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(
                JSON.Member("metric", String.coder)
            ),
            forward: { values throws(JSON.Error) in Self(parameters: ((), values)) },
            backward: { (value: borrowing Self) throws(JSON.Error) in value.parameters.1 }
        )
    }
}
