public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5.Accounts.Subaccounts.IpPools {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponse
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPools.All: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPools.All.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/accounts/subaccounts/ip_pools/all"
    }
}
