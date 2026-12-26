public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts1.V3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var pages: MailgunContracts1.V3.Lists.Members.Pages { get }
            func list(listAddress: String, _ query: MailgunContracts1.V3.Lists.Members.Request.ListQuery) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.List
            func create(listAddress: String, _ request: MailgunContracts1.V3.Lists.Members.Request.Create) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.Create
            func get(listAddress: String, memberAddress: String) async throws(Mailgun.Failure) -> Mailgun.ListMemberResponse
            func replace(
                listAddress: String,
                memberAddress: String,
                _ request: MailgunContracts1.V3.Lists.Members.Request.Replace
            ) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.Replace
            func delete(listAddress: String, memberAddress: String) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Members.Reply.Delete
        }
    }
}

extension MailgunContracts1.V3.Lists.Members: HTTP.Interface {}

extension MailgunContracts1.V3.Lists.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/lists"
        \.listAddress
        "members"
        HTTP.Query.form(MailgunContracts1.V3.Lists.Members.Request.ListQuery.self)
    }
}

extension MailgunContracts1.V3.Lists.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/lists"
        \.listAddress
        "members"
        HTTP.Body.multipart(MailgunContracts1.V3.Lists.Members.Request.Create.self)
    }
}

extension MailgunContracts1.V3.Lists.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/lists/{}/members/pages")
        "v3/lists"
        \.listAddress
        "members"
        \.memberAddress
    }
}

extension MailgunContracts1.V3.Lists.Members.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/lists"
        \.listAddress
        "members"
        \.memberAddress
        HTTP.Body.multipart(MailgunContracts1.V3.Lists.Members.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Lists.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/lists"
        \.listAddress
        "members"
        \.memberAddress
    }
}

extension MailgunContracts1.V3.Lists.Members {
    public enum Request {}
}

extension MailgunContracts1.V3.Lists.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var address: String?
        public var subscribed: Bool?
        public var limit: Int64?
        public var skip: Int64?

        public init(address: String? = nil, subscribed: Bool? = nil, limit: Int64? = nil, skip: Int64? = nil) {
            self.address = address
            self.subscribed = subscribed
            self.limit = limit
            self.skip = skip
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String?
        public var name: String?
        public var vars: Mailgun.Encoded<JSON>?
        public var subscribed: Bool?
        public var upsert: Bool?

        public init(address: String? = nil, name: String? = nil, vars: Mailgun.Encoded<JSON>? = nil, subscribed: Bool? = nil, upsert: Bool? = nil) {
            self.address = address
            self.name = name
            self.vars = vars
            self.subscribed = subscribed
            self.upsert = upsert
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String?
        public var name: String?
        public var vars: Mailgun.Encoded<JSON>?
        public var subscribed: Bool?

        public init(address: String? = nil, name: String? = nil, vars: Mailgun.Encoded<JSON>? = nil, subscribed: Bool? = nil) {
            self.address = address
            self.name = name
            self.vars = vars
            self.subscribed = subscribed
        }
    }
}

extension MailgunContracts1.V3.Lists.Members {
    public enum Reply {}
}

extension MailgunContracts1.V3.Lists.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var items: [Mailgun.ListMemberResponse]?

        public init(totalCount: Int64? = nil, items: [Mailgun.ListMemberResponse]? = nil) {
            self.totalCount = totalCount
            self.items = items
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var member: Mailgun.ListMemberResponse?
        public var message: String?

        public init(member: Mailgun.ListMemberResponse? = nil, message: String? = nil) {
            self.member = member
            self.message = message
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var member: Mailgun.ListMemberResponse?
        public var message: String?

        public init(member: Mailgun.ListMemberResponse? = nil, message: String? = nil) {
            self.member = member
            self.message = message
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var member: MailgunContracts1.V3.Lists.Members.Reply.Delete.Member?

        public init(member: MailgunContracts1.V3.Lists.Members.Reply.Delete.Member? = nil) {
            self.member = member
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(address: values.address, name: values.name, vars: values.vars, subscribed: values.subscribed, upsert: values.upsert)
    }

    public var values: Values { .init(address: address, name: name, vars: vars, subscribed: subscribed, upsert: upsert) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["vars": "application/json"] }
}

extension MailgunContracts1.V3.Lists.Members.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var address: String?
        public var name: String?
        public var vars: Mailgun.Encoded<JSON>?
        public var subscribed: Bool?
        public var upsert: Bool?

        public init(address: String? = nil, name: String? = nil, vars: Mailgun.Encoded<JSON>? = nil, subscribed: Bool? = nil, upsert: Bool? = nil) {
            self.address = address
            self.name = name
            self.vars = vars
            self.subscribed = subscribed
            self.upsert = upsert
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(address: values.address, name: values.name, vars: values.vars, subscribed: values.subscribed)
    }

    public var values: Values { .init(address: address, name: name, vars: vars, subscribed: subscribed) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["vars": "application/json"] }
}

extension MailgunContracts1.V3.Lists.Members.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var address: String?
        public var name: String?
        public var vars: Mailgun.Encoded<JSON>?
        public var subscribed: Bool?

        public init(address: String? = nil, name: String? = nil, vars: Mailgun.Encoded<JSON>? = nil, subscribed: Bool? = nil) {
            self.address = address
            self.name = name
            self.vars = vars
            self.subscribed = subscribed
        }
    }
}

extension MailgunContracts1.V3.Lists.Members.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Member: Hashable, Sendable, JSON.Coded {
        public var address: String?

        public init(address: String? = nil) {
            self.address = address
        }
    }
}
