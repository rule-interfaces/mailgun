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
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var versions: MailgunContracts2.V4.Templates.Versions { get }
            var copy: MailgunContracts2.V4.Templates.Copy { get }
            var rename: MailgunContracts2.V4.Templates.Rename { get }
            func get(_ query: MailgunContracts2.V4.Templates.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse
            func create(_ request: MailgunContracts2.V4.Templates.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse
            func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func get(
                templateName: String,
                _ query: MailgunContracts2.V4.Templates.Request.GetTemplateNameQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse
            func replace(
                templateName: String,
                _ request: MailgunContracts2.V4.Templates.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
            func delete(templateName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension MailgunContracts2.V4.Templates: HTTP.Interface {}

extension MailgunContracts2.V4.Templates.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        HTTP.Query.form(MailgunContracts2.V4.Templates.Request.GetQuery.self)
    }
}

extension MailgunContracts2.V4.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/templates"
        HTTP.Body.multipart(MailgunContracts2.V4.Templates.Request.Create.self)
    }
}

extension MailgunContracts2.V4.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/templates"
    }
}

extension MailgunContracts2.V4.Templates.GetTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        \.templateName
        HTTP.Query.form(MailgunContracts2.V4.Templates.Request.GetTemplateNameQuery.self)
    }
}

extension MailgunContracts2.V4.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/templates"
        \.templateName
        HTTP.Body.multipart(MailgunContracts2.V4.Templates.Request.Replace.self)
    }
}

extension MailgunContracts2.V4.Templates.DeleteTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/templates"
        \.templateName
    }
}

extension MailgunContracts2.V4.Templates {
    public enum Request {}
}

extension MailgunContracts2.V4.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: MailgunContracts2.V4.Templates.Request.GetQuery.Page?
        public var limit: Int64?
        public var p: String?

        public init(page: MailgunContracts2.V4.Templates.Request.GetQuery.Page? = nil, limit: Int64? = nil, p: String? = nil) {
            self.page = page
            self.limit = limit
            self.p = p
        }
    }
}

extension MailgunContracts2.V4.Templates.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var description: String?
        public var createdBy: String?
        public var template: String?
        public var tag: String?
        public var comment: String?
        public var headers: String?

        public init(name: String, description: String? = nil, createdBy: String? = nil, template: String? = nil, tag: String? = nil, comment: String? = nil, headers: String? = nil) {
            self.name = name
            self.description = description
            self.createdBy = createdBy
            self.template = template
            self.tag = tag
            self.comment = comment
            self.headers = headers
        }
    }
}

extension MailgunContracts2.V4.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTemplateNameQuery: Hashable, Sendable, Form.Coded {
        public var active: String?

        public init(active: String? = nil) {
            self.active = active
        }
    }
}

extension MailgunContracts2.V4.Templates.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}

extension MailgunContracts2.V4.Templates.Request.GetQuery.Page {
    public var description: String { rawValue }
}

extension MailgunContracts2.V4.Templates.Request.GetQuery {
    public enum Page: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case first
        case last
        case next
        case previous
    }
}

extension MailgunContracts2.V4.Templates.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(name: values.name, description: values.description, createdBy: values.createdBy, template: values.template, tag: values.tag, comment: values.comment, headers: values.headers)
    }

    public var values: Values { .init(name: name, description: description, createdBy: createdBy, template: template, tag: tag, comment: comment, headers: headers) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V4.Templates.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var description: String?
        @Named("createdBy")
        public var createdBy: String?
        public var template: String?
        public var tag: String?
        public var comment: String?
        public var headers: String?

        public init(name: String, description: String? = nil, createdBy: String? = nil, template: String? = nil, tag: String? = nil, comment: String? = nil, headers: String? = nil) {
            self.name = name
            self.description = description
            self.createdBy = createdBy
            self.template = template
            self.tag = tag
            self.comment = comment
            self.headers = headers
        }
    }
}

extension MailgunContracts2.V4.Templates.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(description: values.description)
    }

    public var values: Values { .init(description: description) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V4.Templates.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}
