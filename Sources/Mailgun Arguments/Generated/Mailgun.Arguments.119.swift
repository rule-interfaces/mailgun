import Coder
public import JSON
public import Mailgun

extension Mailgun.API.V5.Accounts.Subaccounts.IpPools.All.List.Input: JSON.Coded {
    public static var coder: some JSON.Coding<Self> {
        Map.Coder(
            upstream: JSON.Object(),
            forward: { (_: Void) throws(JSON.Error) in Self(parameters: ()) },
            backward: { (_: borrowing Self) throws(JSON.Error) in () }
        )
    }
}
