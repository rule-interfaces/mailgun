public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Ips.Details {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MailgunContracts1.V3.Ips.Details.All.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountListIpsDetailedIPsResponseDoc
        }
    }
}

extension MailgunContracts1.V3.Ips.Details.All: HTTP.Interface {}

extension MailgunContracts1.V3.Ips.Details.All.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/details/all"
        HTTP.Query.form(MailgunContracts1.V3.Ips.Details.All.Request.ListQuery.self)
    }
}

extension MailgunContracts1.V3.Ips.Details.All {
    public enum Request {}
}

extension MailgunContracts1.V3.Ips.Details.All.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var skip: Int64?
        public var poolId: String?
        public var domainId: String?
        public var subaccountId: String?
        public var ip: String?
        public var sortBy: String?
        public var sortOrder: String?

        public init(
            limit: Int64? = nil,
            skip: Int64? = nil,
            poolId: String? = nil,
            domainId: String? = nil,
            subaccountId: String? = nil,
            ip: String? = nil,
            sortBy: String? = nil,
            sortOrder: String? = nil
        ) {
            self.limit = limit
            self.skip = skip
            self.poolId = poolId
            self.domainId = domainId
            self.subaccountId = subaccountId
            self.ip = ip
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}
