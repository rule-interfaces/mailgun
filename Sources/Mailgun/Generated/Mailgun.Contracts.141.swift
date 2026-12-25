public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5.Accounts.Subaccounts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpPool: IpPool.Interface, Sendable {
        public protocol Interface {
            func replace(subaccountId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse
            func delete(
                subaccountId: String,
                _ query: Mailgun.API.V5.Accounts.Subaccounts.IpPool.Request.DeleteQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPool: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPool.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v5/accounts/subaccounts"
        \.subaccountId
        "ip_pool"
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPool.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v5/accounts/subaccounts"
        \.subaccountId
        "ip_pool"
        HTTP.Query.form(Mailgun.API.V5.Accounts.Subaccounts.IpPool.Request.DeleteQuery.self)
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPool {
    public enum Request {}
}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var poolId: String

        public init(poolId: String) {
            self.poolId = poolId
        }
    }
}
