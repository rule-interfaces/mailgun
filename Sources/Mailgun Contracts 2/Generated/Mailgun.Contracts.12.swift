import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Address.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func get(listId: String, _ headers: MailgunContracts2.V4.Address.Validate.Bulk.Request.GetListIdHeaders) async throws(Mailgun.Failure) -> Mailgun.GetResponse
            func update(listId: String, _ request: MailgunContracts2.V4.Address.Validate.Bulk.Request.Update) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiBulkPostResponse
            func delete(listId: String, _ headers: MailgunContracts2.V4.Address.Validate.Bulk.Request.DeleteHeaders) async throws(Mailgun.Failure) -> [String: JSON]
            func options(listId: String, _ headers: MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders) async throws(Mailgun.Failure) -> String
            func get(_ headers: MailgunContracts2.V4.Address.Validate.Bulk.Request.GetHeaders) async throws(Mailgun.Failure) -> Mailgun.GetResponse
            func options(_ headers: MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsHeaders) async throws(Mailgun.Failure) -> String
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk: HTTP.Interface {}

extension MailgunContracts2.V4.Address.Validate.Bulk.GetListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate/bulk"
        \.listId
        HTTP.Header.record(MailgunContracts2.V4.Address.Validate.Bulk.Request.GetListIdHeaders.self)
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/address/validate/bulk"
        \.listId
        HTTP.Body.multipart(MailgunContracts2.V4.Address.Validate.Bulk.Request.Update.self)
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/address/validate/bulk"
        \.listId
        HTTP.Header.record(MailgunContracts2.V4.Address.Validate.Bulk.Request.DeleteHeaders.self)
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.OptionsListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "v4/address/validate/bulk"
        \.listId
        HTTP.Header.record(MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders.self)
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.GetHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate/bulk"
        HTTP.Header.record(MailgunContracts2.V4.Address.Validate.Bulk.Request.GetHeaders.self)
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.OptionsHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "v4/address/validate/bulk"
        HTTP.Header.record(MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsHeaders.self)
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk {
    public enum Request {}
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request {
    public struct GetListIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request {
    public struct OptionsListIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request {
    public struct OptionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Structure {
    public typealias Offered = Interface::Interface.Offer<
        Interface::Interface.Cons<
            MailgunContracts2.V4.Address.Validate.Bulk.GetListId,
            Interface::Interface.Cons<
                MailgunContracts2.V4.Address.Validate.Bulk.Delete,
                Interface::Interface.Cons<
                    MailgunContracts2.V4.Address.Validate.Bulk.OptionsListId,
                    Interface::Interface.Cons<
                        MailgunContracts2.V4.Address.Validate.Bulk.GetHeaders,
                        Interface::Interface.Cons<MailgunContracts2.V4.Address.Validate.Bulk.OptionsHeaders, Interface::Interface.Empty<MailgunContracts2.V4.Address.Validate.Bulk>>
                    >
                >
            >
        >,
        Interface::Interface.Empty<MailgunContracts2.V4.Address.Validate.Bulk>
    >
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.GetListIdHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.GetListIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.DeleteHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.GetHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts2.V4.Address.Validate.Bulk.Request.OptionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}
