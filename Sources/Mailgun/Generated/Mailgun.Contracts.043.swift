public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tag: Tag.Interface, Sendable {
        public protocol Interface {
            var stats: Mailgun.API.V3.Tag.Stats { get }
            func get(domain: String, _ query: Mailgun.API.V3.Tag.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutModelTagsTagItem
            func replace(domain: String, _ query: Mailgun.API.V3.Tag.Request.ReplaceQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(domain: String, _ query: Mailgun.API.V3.Tag.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Tag: HTTP.Interface {}

extension Mailgun.API.V3.Tag.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "tag"
        HTTP.Query.form(Mailgun.API.V3.Tag.Request.GetQuery.self)
    }
}

extension Mailgun.API.V3.Tag.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3"
        \.domain
        "tag"
        HTTP.Query.form(Mailgun.API.V3.Tag.Request.ReplaceQuery.self)
    }
}

extension Mailgun.API.V3.Tag.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domain
        "tag"
        HTTP.Query.form(Mailgun.API.V3.Tag.Request.DeleteQuery.self)
    }
}

extension Mailgun.API.V3.Tag {
    public enum Request {}
}

extension Mailgun.API.V3.Tag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var tag: String

        public init(tag: String) {
            self.tag = tag
        }
    }
}

extension Mailgun.API.V3.Tag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var tag: String
        public var description: String?

        public init(tag: String, description: String? = nil) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Mailgun.API.V3.Tag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var tag: String?

        public init(tag: String? = nil) {
            self.tag = tag
        }
    }
}
