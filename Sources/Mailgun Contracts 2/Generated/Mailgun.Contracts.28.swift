import Coder_Macros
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

extension MailgunContracts2.V1.DynamicPools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts2.V1.DynamicPools.History.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchApiListHistoryResponse
        }
    }
}

extension MailgunContracts2.V1.DynamicPools.History: HTTP.Interface {}

extension MailgunContracts2.V1.DynamicPools.History.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dynamic_pools/history"
        HTTP.Query.form(MailgunContracts2.V1.DynamicPools.History.Request.GetQuery.self)
    }
}

extension MailgunContracts2.V1.DynamicPools.History {
    public enum Request {}
}

extension MailgunContracts2.V1.DynamicPools.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("Limit")
        public var limit: Int64?
        public var includeSubaccounts: Bool?
        public var domain: String?
        public var before: String?
        public var after: String?
        public var movedTo: String?
        public var movedFrom: String?

        public init(limit: Int64? = nil, includeSubaccounts: Bool? = nil, domain: String? = nil, before: String? = nil, after: String? = nil, movedTo: String? = nil, movedFrom: String? = nil) {
            self.limit = limit
            self.includeSubaccounts = includeSubaccounts
            self.domain = domain
            self.before = before
            self.after = after
            self.movedTo = movedTo
            self.movedFrom = movedFrom
        }
    }
}
