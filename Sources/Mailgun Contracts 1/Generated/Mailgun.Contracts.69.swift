import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func get(listId: String, _ headers: MailgunContracts1.V3.Lists.Validate.Request.GetHeaders) async throws(Mailgun.Failure) -> Mailgun.GetResponse
            func create(listId: String, _ headers: MailgunContracts1.V3.Lists.Validate.Request.CreateHeaders) async throws(Mailgun.Failure) -> [String: JSON]
            func delete(listId: String, _ headers: MailgunContracts1.V3.Lists.Validate.Request.DeleteHeaders) async throws(Mailgun.Failure) -> [String: JSON]
        }
    }
}

extension MailgunContracts1.V3.Lists.Validate: HTTP.Interface {}

extension MailgunContracts1.V3.Lists.Validate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/lists"
        \.listId
        "validate"
        HTTP.Header.record(MailgunContracts1.V3.Lists.Validate.Request.GetHeaders.self)
    }
}

extension MailgunContracts1.V3.Lists.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/lists"
        \.listId
        "validate"
        HTTP.Header.record(MailgunContracts1.V3.Lists.Validate.Request.CreateHeaders.self)
    }
}

extension MailgunContracts1.V3.Lists.Validate.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/lists"
        \.listId
        "validate"
        HTTP.Header.record(MailgunContracts1.V3.Lists.Validate.Request.DeleteHeaders.self)
    }
}

extension MailgunContracts1.V3.Lists.Validate {
    public enum Request {}
}

extension MailgunContracts1.V3.Lists.Validate.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts1.V3.Lists.Validate.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts1.V3.Lists.Validate.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts1.V3.Lists.Validate.Request.GetHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts1.V3.Lists.Validate.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts1.V3.Lists.Validate.Request.CreateHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts1.V3.Lists.Validate.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts1.V3.Lists.Validate.Request.DeleteHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts1.V3.Lists.Validate.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}
