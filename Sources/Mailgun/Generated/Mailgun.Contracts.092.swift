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

extension Mailgun.API.V4.Address.Validate {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func get(listId: String, _ headers: Mailgun.API.V4.Address.Validate.Bulk.Request.GetListIdHeaders) async throws(Mailgun.Failure) -> Mailgun.GetResponse
            func update(listId: String, _ request: Mailgun.API.V4.Address.Validate.Bulk.Request.Update) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiBulkPostResponse
            func delete(listId: String, _ headers: Mailgun.API.V4.Address.Validate.Bulk.Request.DeleteHeaders) async throws(Mailgun.Failure) -> [String: JSON]
            func options(listId: String, _ headers: Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders) async throws(Mailgun.Failure)
            func get(_ headers: Mailgun.API.V4.Address.Validate.Bulk.Request.GetHeadersHeaders) async throws(Mailgun.Failure) -> Mailgun.GetResponse
            func options(_ headers: Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsHeadersHeaders) async throws(Mailgun.Failure)
        }
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk: HTTP.Interface {}

extension Mailgun.API.V4.Address.Validate.Bulk.GetListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate/bulk"
        \.listId
        HTTP.Header.record(Mailgun.API.V4.Address.Validate.Bulk.Request.GetListIdHeaders.self)
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/address/validate/bulk"
        \.listId
        HTTP.Body.multipart(Mailgun.API.V4.Address.Validate.Bulk.Request.Update.self)
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/address/validate/bulk"
        \.listId
        HTTP.Header.record(Mailgun.API.V4.Address.Validate.Bulk.Request.DeleteHeaders.self)
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.OptionsListId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "v4/address/validate/bulk"
        \.listId
        HTTP.Header.record(Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders.self)
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.GetHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate/bulk"
        HTTP.Header.record(Mailgun.API.V4.Address.Validate.Bulk.Request.GetHeadersHeaders.self)
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.OptionsHeaders: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "v4/address/validate/bulk"
        HTTP.Header.record(Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsHeadersHeaders.self)
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk {
    public enum Request {}
}

extension Mailgun.API.V4.Address.Validate.Bulk.Request {
    public struct GetListIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }

        public static var names: [String] { ["X-Mailgun-Account-Id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xMailgunAccountId: values.xMailgunAccountId)
        }

        public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Mailgun-Account-Id")
            public var xMailgunAccountId: String

            public init(xMailgunAccountId: String) {
                self.xMailgunAccountId = xMailgunAccountId
            }
        }
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }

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

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {

            public init() {
            }
        }
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }

        public static var names: [String] { ["X-Mailgun-Account-Id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xMailgunAccountId: values.xMailgunAccountId)
        }

        public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Mailgun-Account-Id")
            public var xMailgunAccountId: String

            public init(xMailgunAccountId: String) {
                self.xMailgunAccountId = xMailgunAccountId
            }
        }
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Request {
    public struct OptionsListIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }

        public static var names: [String] { ["X-Mailgun-Account-Id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xMailgunAccountId: values.xMailgunAccountId)
        }

        public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Mailgun-Account-Id")
            public var xMailgunAccountId: String

            public init(xMailgunAccountId: String) {
                self.xMailgunAccountId = xMailgunAccountId
            }
        }
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Request {
    public struct GetHeadersHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }

        public static var names: [String] { ["X-Mailgun-Account-Id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xMailgunAccountId: values.xMailgunAccountId)
        }

        public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Mailgun-Account-Id")
            public var xMailgunAccountId: String

            public init(xMailgunAccountId: String) {
                self.xMailgunAccountId = xMailgunAccountId
            }
        }
    }
}

extension Mailgun.API.V4.Address.Validate.Bulk.Request {
    public struct OptionsHeadersHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }

        public static var names: [String] { ["X-Mailgun-Account-Id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(xMailgunAccountId: values.xMailgunAccountId)
        }

        public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("X-Mailgun-Account-Id")
            public var xMailgunAccountId: String

            public init(xMailgunAccountId: String) {
                self.xMailgunAccountId = xMailgunAccountId
            }
        }
    }
}
