import Coder_Macros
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

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var members: MailgunContracts1.V3.Lists.Members { get }
            var pages: MailgunContracts1.V3.Lists.Pages { get }
            var validate: MailgunContracts1.V3.Lists.Validate { get }
            func list(_ query: MailgunContracts1.V3.Lists.Request.ListQuery) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.List
            func create(_ request: MailgunContracts1.V3.Lists.Request.Create) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Create
            func membersJson(listAddress: String, _ query: MailgunContracts1.V3.Lists.Request.MembersJsonQuery) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.MembersJson
            func membersCsv(listAddress: String, _ request: MailgunContracts1.V3.Lists.Request.MembersCsv) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.MembersCsv
            func get(listAddress: String) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Get
            func replace(listAddress: String, _ request: MailgunContracts1.V3.Lists.Request.Replace) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Replace
            func delete(listAddress: String) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Lists.Reply.Delete
        }
    }
}

extension MailgunContracts1.V3.Lists: HTTP.Interface {}

extension MailgunContracts1.V3.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/lists"
        HTTP.Query.form(MailgunContracts1.V3.Lists.Request.ListQuery.self)
    }
}

extension MailgunContracts1.V3.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/lists"
        HTTP.Body.multipart(MailgunContracts1.V3.Lists.Request.Create.self)
    }
}

extension MailgunContracts1.V3.Lists.MembersJson: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/lists"
        \.listAddress
        "members.json"
        HTTP.Query.form(MailgunContracts1.V3.Lists.Request.MembersJsonQuery.self)
    }
}

extension MailgunContracts1.V3.Lists.MembersCsv: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/lists"
        \.listAddress
        "members.csv"
        HTTP.Body.multipart(MailgunContracts1.V3.Lists.Request.MembersCsv.self)
    }
}

extension MailgunContracts1.V3.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/lists/pages")
        "v3/lists"
        \.listAddress
    }
}

extension MailgunContracts1.V3.Lists.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/lists"
        \.listAddress
        HTTP.Body.multipart(MailgunContracts1.V3.Lists.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Lists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/lists"
        \.listAddress
    }
}

extension MailgunContracts1.V3.Lists {
    public enum Request {}
}

extension MailgunContracts1.V3.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: String?
        public var skip: String?
        public var address: String?

        public init(limit: String? = nil, skip: String? = nil, address: String? = nil) {
            self.limit = limit
            self.skip = skip
            self.address = address
        }
    }
}

extension MailgunContracts1.V3.Lists.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String
        public var name: String?
        public var description: String?
        public var accessLevel: String?
        public var replyPreference: String?

        public init(address: String, name: String? = nil, description: String? = nil, accessLevel: String? = nil, replyPreference: String? = nil) {
            self.address = address
            self.name = name
            self.description = description
            self.accessLevel = accessLevel
            self.replyPreference = replyPreference
        }
    }
}

extension MailgunContracts1.V3.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MembersJsonQuery: Hashable, Sendable, Form.Coded {
        public var members: MailgunContracts1.V3.Lists.Request.MembersJsonQuery.Members
        public var upsert: Bool?

        public init(members: MailgunContracts1.V3.Lists.Request.MembersJsonQuery.Members, upsert: Bool? = nil) {
            self.members = members
            self.upsert = upsert
        }
    }
}

extension MailgunContracts1.V3.Lists.Request {
    public struct MembersCsv: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var subscribed: Bool?
        public var upsert: Bool?
        public var members: String?

        public init(subscribed: Bool? = nil, upsert: Bool? = nil, members: String? = nil) {
            self.subscribed = subscribed
            self.upsert = upsert
            self.members = members
        }
    }
}

extension MailgunContracts1.V3.Lists.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String?
        public var description: String?
        public var name: String?
        public var accessLevel: String?
        public var replyReference: String?
        public var listId: String?

        public init(address: String? = nil, description: String? = nil, name: String? = nil, accessLevel: String? = nil, replyReference: String? = nil, listId: String? = nil) {
            self.address = address
            self.description = description
            self.name = name
            self.accessLevel = accessLevel
            self.replyReference = replyReference
            self.listId = listId
        }
    }
}

extension MailgunContracts1.V3.Lists {
    public enum Reply {}
}

extension MailgunContracts1.V3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var items: [Mailgun.MailingListResponse]?

        public init(totalCount: Int64? = nil, items: [Mailgun.MailingListResponse]? = nil) {
            self.totalCount = totalCount
            self.items = items
        }
    }
}

extension MailgunContracts1.V3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var list: Mailgun.MailingListResponse?

        public init(list: Mailgun.MailingListResponse? = nil) {
            self.list = list
        }
    }
}

extension MailgunContracts1.V3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersJson: Hashable, Sendable, JSON.Coded {
        public var list: Mailgun.MailingListResponse?
        @Named("task-id")
        public var taskId: String?
        public var message: String?

        public init(list: Mailgun.MailingListResponse? = nil, taskId: String? = nil, message: String? = nil) {
            self.list = list
            self.taskId = taskId
            self.message = message
        }
    }
}

extension MailgunContracts1.V3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersCsv: Hashable, Sendable, JSON.Coded {
        public var list: Mailgun.MailingListResponse?
        @Named("task-id")
        public var taskId: String?
        public var message: String?

        public init(list: Mailgun.MailingListResponse? = nil, taskId: String? = nil, message: String? = nil) {
            self.list = list
            self.taskId = taskId
            self.message = message
        }
    }
}

extension MailgunContracts1.V3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var list: Mailgun.MailingListResponse?

        public init(list: Mailgun.MailingListResponse? = nil) {
            self.list = list
        }
    }
}

extension MailgunContracts1.V3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var list: Mailgun.MailingListResponse?

        public init(message: String? = nil, list: Mailgun.MailingListResponse? = nil) {
            self.message = message
            self.list = list
        }
    }
}

extension MailgunContracts1.V3.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var message: String?

        public init(address: String? = nil, message: String? = nil) {
            self.address = address
            self.message = message
        }
    }
}

extension MailgunContracts1.V3.Lists.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(address: values.address, name: values.name, description: values.description, accessLevel: values.accessLevel, replyPreference: values.replyPreference)
    }

    public var values: Values { .init(address: address, name: name, description: description, accessLevel: accessLevel, replyPreference: replyPreference) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Lists.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var address: String
        public var name: String?
        public var description: String?
        public var accessLevel: String?
        public var replyPreference: String?

        public init(address: String, name: String? = nil, description: String? = nil, accessLevel: String? = nil, replyPreference: String? = nil) {
            self.address = address
            self.name = name
            self.description = description
            self.accessLevel = accessLevel
            self.replyPreference = replyPreference
        }
    }
}

extension MailgunContracts1.V3.Lists.Request.MembersJsonQuery.Members {
    public static var fields: Mailgun.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Mailgun.read(String.fields, node) { return .text(value) }
                if let value = Mailgun.read(Form.Repeated(Mailgun.ListMemberRequestForm.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Mailgun.ListMemberRequestForm.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MailgunContracts1.V3.Lists.Request.MembersJsonQuery {
    public indirect enum Members: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([Mailgun.ListMemberRequestForm])
    }
}

extension MailgunContracts1.V3.Lists.Request.MembersCsv {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(subscribed: values.subscribed, upsert: values.upsert, members: values.members)
    }

    public var values: Values { .init(subscribed: subscribed, upsert: upsert, members: members) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Lists.Request.MembersCsv {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var subscribed: Bool?
        public var upsert: Bool?
        public var members: String?

        public init(subscribed: Bool? = nil, upsert: Bool? = nil, members: String? = nil) {
            self.subscribed = subscribed
            self.upsert = upsert
            self.members = members
        }
    }
}

extension MailgunContracts1.V3.Lists.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(address: values.address, description: values.description, name: values.name, accessLevel: values.accessLevel, replyReference: values.replyReference, listId: values.listId)
    }

    public var values: Values { .init(address: address, description: description, name: name, accessLevel: accessLevel, replyReference: replyReference, listId: listId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Lists.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var address: String?
        public var description: String?
        public var name: String?
        public var accessLevel: String?
        public var replyReference: String?
        @Named("list-id")
        public var listId: String?

        public init(address: String? = nil, description: String? = nil, name: String? = nil, accessLevel: String? = nil, replyReference: String? = nil, listId: String? = nil) {
            self.address = address
            self.description = description
            self.name = name
            self.accessLevel = accessLevel
            self.replyReference = replyReference
            self.listId = listId
        }
    }
}
