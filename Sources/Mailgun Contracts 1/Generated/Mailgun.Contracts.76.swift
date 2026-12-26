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

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forwards: Forwards.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule
            func replace(id: String, _ query: MailgunContracts1.V3.Forwards.Request.ReplaceQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule
            func delete(id: String, _ query: MailgunContracts1.V3.Forwards.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func get(_ query: MailgunContracts1.V3.Forwards.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiListForwardsRulesResp
            func create(_ query: MailgunContracts1.V3.Forwards.Request.CreateQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule
        }
    }
}

extension MailgunContracts1.V3.Forwards: HTTP.Interface {}

extension MailgunContracts1.V3.Forwards.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/forwards"
        \.id
    }
}

extension MailgunContracts1.V3.Forwards.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/forwards"
        \.id
        HTTP.Query.form(MailgunContracts1.V3.Forwards.Request.ReplaceQuery.self)
    }
}

extension MailgunContracts1.V3.Forwards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/forwards"
        \.id
        HTTP.Query.form(MailgunContracts1.V3.Forwards.Request.DeleteQuery.self)
    }
}

extension MailgunContracts1.V3.Forwards.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/forwards"
        HTTP.Query.form(MailgunContracts1.V3.Forwards.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Forwards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/forwards"
        HTTP.Query.form(MailgunContracts1.V3.Forwards.Request.CreateQuery.self)
    }
}

extension MailgunContracts1.V3.Forwards {
    public enum Request {}
}

extension MailgunContracts1.V3.Forwards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var match: String?
        @Named("forward.url")
        public var forwardUrl: String?
        @Named("forward.recipient")
        public var forwardRecipient: String?
        @Named("forward.store")
        public var forwardStore: String?

        public init(match: String? = nil, forwardUrl: String? = nil, forwardRecipient: String? = nil, forwardStore: String? = nil) {
            self.match = match
            self.forwardUrl = forwardUrl
            self.forwardRecipient = forwardRecipient
            self.forwardStore = forwardStore
        }
    }
}

extension MailgunContracts1.V3.Forwards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("domain.name")
        public var domainName: String?

        public init(domainName: String? = nil) {
            self.domainName = domainName
        }
    }
}

extension MailgunContracts1.V3.Forwards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: String
        public var limit: Int64
        @Named("domain.name")
        public var domainName: String?
        public var search: String?

        public init(page: String, limit: Int64, domainName: String? = nil, search: String? = nil) {
            self.page = page
            self.limit = limit
            self.domainName = domainName
            self.search = search
        }
    }
}

extension MailgunContracts1.V3.Forwards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var match: String
        @Named("forward.url")
        public var forwardUrl: String
        @Named("forward.recipient")
        public var forwardRecipient: String
        @Named("forward.store")
        public var forwardStore: String

        public init(match: String, forwardUrl: String, forwardRecipient: String, forwardStore: String) {
            self.match = match
            self.forwardUrl = forwardUrl
            self.forwardRecipient = forwardRecipient
            self.forwardStore = forwardStore
        }
    }
}
