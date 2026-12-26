public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tag: Tag.Interface, Sendable {
        public protocol Interface {
            var stats: MailgunContracts1.V3.Tag.Stats { get }
            func get(domain: String, _ query: MailgunContracts1.V3.Tag.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutModelTagsTagItem
            func replace(domain: String, _ query: MailgunContracts1.V3.Tag.Request.ReplaceQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(domain: String, _ query: MailgunContracts1.V3.Tag.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Tag: HTTP.Interface {}

extension MailgunContracts1.V3.Tag.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/ips/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domain
        "tag"
        HTTP.Query.form(MailgunContracts1.V3.Tag.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Tag.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("v3/forwards/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domain
        "tag"
        HTTP.Query.form(MailgunContracts1.V3.Tag.Request.ReplaceQuery.self)
    }
}

extension MailgunContracts1.V3.Tag.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}", "v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domain
        "tag"
        HTTP.Query.form(MailgunContracts1.V3.Tag.Request.DeleteQuery.self)
    }
}

extension MailgunContracts1.V3.Tag {
    public enum Request {}
}

extension MailgunContracts1.V3.Tag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var tag: String

        public init(tag: String) {
            self.tag = tag
        }
    }
}

extension MailgunContracts1.V3.Tag.Request {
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

extension MailgunContracts1.V3.Tag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var tag: String?

        public init(tag: String? = nil) {
            self.tag = tag
        }
    }
}
