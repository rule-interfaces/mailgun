public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            var match: Mailgun.API.V3.Routes.Match { get }
            func list(_ query: Mailgun.API.V3.Routes.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.List
            func create(_ request: Mailgun.API.V3.Routes.Request.Create) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Create
            func get(id: String) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Get
            func replace(id: String, _ request: Mailgun.API.V3.Routes.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Replace
            func delete(id: String) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Delete
        }
    }
}

extension Mailgun.API.V3.Routes: HTTP.Interface {}

extension Mailgun.API.V3.Routes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/routes"
        HTTP.Query.form(Mailgun.API.V3.Routes.Request.ListQuery.self)
    }
}

extension Mailgun.API.V3.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/routes"
        HTTP.Body.form(Mailgun.API.V3.Routes.Request.Create.self)
    }
}

extension Mailgun.API.V3.Routes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/routes"
        \.id
    }
}

extension Mailgun.API.V3.Routes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/routes"
        \.id
        HTTP.Body.form(Mailgun.API.V3.Routes.Request.Replace.self)
    }
}

extension Mailgun.API.V3.Routes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/routes"
        \.id
    }
}

extension Mailgun.API.V3.Routes {
    public enum Request {}
}

extension Mailgun.API.V3.Routes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var skip: String?
        public var limit: String?

        public init(skip: String? = nil, limit: String? = nil) {
            self.skip = skip
            self.limit = limit
        }
    }
}

extension Mailgun.API.V3.Routes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var expression: String
        public var priority: Int64?
        public var description: String?
        public var action: [String]?

        public init(expression: String, priority: Int64? = nil, description: String? = nil, action: [String]? = nil) {
            self.expression = expression
            self.priority = priority
            self.description = description
            self.action = action
        }
    }
}

extension Mailgun.API.V3.Routes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Replace: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var priority: Int64?
        public var description: String?
        public var expression: String?
        public var action: [String]?

        public init(id: String? = nil, priority: Int64? = nil, description: String? = nil, expression: String? = nil, action: [String]? = nil) {
            self.id = id
            self.priority = priority
            self.description = description
            self.expression = expression
            self.action = action
        }
    }
}

extension Mailgun.API.V3.Routes {
    public enum Reply {}
}

extension Mailgun.API.V3.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var items: [Mailgun.RouteResponse]?

        public init(totalCount: Int64? = nil, items: [Mailgun.RouteResponse]? = nil) {
            self.totalCount = totalCount
            self.items = items
        }
    }
}

extension Mailgun.API.V3.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var route: Mailgun.RouteResponse?

        public init(message: String? = nil, route: Mailgun.RouteResponse? = nil) {
            self.message = message
            self.route = route
        }
    }
}

extension Mailgun.API.V3.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var route: Mailgun.RouteResponse?

        public init(route: Mailgun.RouteResponse? = nil) {
            self.route = route
        }
    }
}

extension Mailgun.API.V3.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var route: Mailgun.RouteResponse?

        public init(message: String? = nil, route: Mailgun.RouteResponse? = nil) {
            self.message = message
            self.route = route
        }
    }
}

extension Mailgun.API.V3.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var id: String?

        public init(message: String? = nil, id: String? = nil) {
            self.message = message
            self.id = id
        }
    }
}
