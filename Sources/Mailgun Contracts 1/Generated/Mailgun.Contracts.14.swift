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

extension MailgunContracts1.V3.Domains.All.DynamicPools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enroll: Enroll.Interface, Sendable {
        public protocol Interface {
            func create(_ query: MailgunContracts1.V3.Domains.All.DynamicPools.Enroll.Request.CreateQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Domains.All.DynamicPools.Enroll: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.All.DynamicPools.Enroll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/domains/all/dynamic_pools/enroll"
        HTTP.Query.form(MailgunContracts1.V3.Domains.All.DynamicPools.Enroll.Request.CreateQuery.self)
    }
}

extension MailgunContracts1.V3.Domains.All.DynamicPools.Enroll {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.All.DynamicPools.Enroll.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var includeSubaccounts: Bool

        public init(includeSubaccounts: Bool) {
            self.includeSubaccounts = includeSubaccounts
        }
    }
}
