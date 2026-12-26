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

extension MailgunContracts2.V4.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var copy: MailgunContracts2.V4.Templates.Versions.Copy { get }
            func get(
                templateName: String,
                _ query: MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetVersionsPageResponse
            func create(
                templateName: String,
                _ request: MailgunContracts2.V4.Templates.Versions.Request.Create
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse
            func get(templateName: String, versionName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse
            func replace(
                templateName: String,
                versionName: String,
                _ request: MailgunContracts2.V4.Templates.Versions.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
            func delete(templateName: String, versionName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension MailgunContracts2.V4.Templates.Versions: HTTP.Interface {}

extension MailgunContracts2.V4.Templates.Versions.GetTemplateNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        \.templateName
        "versions"
        HTTP.Query.form(MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery.self)
    }
}

extension MailgunContracts2.V4.Templates.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/templates"
        \.templateName
        "versions"
        HTTP.Body.multipart(MailgunContracts2.V4.Templates.Versions.Request.Create.self)
    }
}

extension MailgunContracts2.V4.Templates.Versions.GetTemplateNameVersionName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        \.templateName
        "versions"
        \.versionName
    }
}

extension MailgunContracts2.V4.Templates.Versions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/templates"
        \.templateName
        "versions"
        \.versionName
        HTTP.Body.multipart(MailgunContracts2.V4.Templates.Versions.Request.Replace.self)
    }
}

extension MailgunContracts2.V4.Templates.Versions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/templates"
        \.templateName
        "versions"
        \.versionName
    }
}

extension MailgunContracts2.V4.Templates.Versions {
    public enum Request {}
}

extension MailgunContracts2.V4.Templates.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTemplateNameQuery: Hashable, Sendable, Form.Coded {
        public var page: MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery.Page?
        public var limit: Int64?
        public var p: String?

        public init(page: MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery.Page? = nil, limit: Int64? = nil, p: String? = nil) {
            self.page = page
            self.limit = limit
            self.p = p
        }
    }
}

extension MailgunContracts2.V4.Templates.Versions.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var template: String
        public var tag: String
        public var comment: String?
        public var active: String?
        public var headers: String?

        public init(template: String, tag: String, comment: String? = nil, active: String? = nil, headers: String? = nil) {
            self.template = template
            self.tag = tag
            self.comment = comment
            self.active = active
            self.headers = headers
        }
    }
}

extension MailgunContracts2.V4.Templates.Versions.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var template: String?
        public var comment: String?
        public var active: String?
        public var headers: String?

        public init(template: String? = nil, comment: String? = nil, active: String? = nil, headers: String? = nil) {
            self.template = template
            self.comment = comment
            self.active = active
            self.headers = headers
        }
    }
}

extension MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery.Page {
    public var description: String { rawValue }
}

extension MailgunContracts2.V4.Templates.Versions.Request.GetTemplateNameQuery {
    public enum Page: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case first
        case last
        case next
        case previous
    }
}

extension MailgunContracts2.V4.Templates.Versions.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(template: values.template, tag: values.tag, comment: values.comment, active: values.active, headers: values.headers)
    }

    public var values: Values { .init(template: template, tag: tag, comment: comment, active: active, headers: headers) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V4.Templates.Versions.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var template: String
        public var tag: String
        public var comment: String?
        public var active: String?
        public var headers: String?

        public init(template: String, tag: String, comment: String? = nil, active: String? = nil, headers: String? = nil) {
            self.template = template
            self.tag = tag
            self.comment = comment
            self.active = active
            self.headers = headers
        }
    }
}

extension MailgunContracts2.V4.Templates.Versions.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(template: values.template, comment: values.comment, active: values.active, headers: values.headers)
    }

    public var values: Values { .init(template: template, comment: comment, active: active, headers: headers) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V4.Templates.Versions.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var template: String?
        public var comment: String?
        public var active: String?
        public var headers: String?

        public init(template: String? = nil, comment: String? = nil, active: String? = nil, headers: String? = nil) {
            self.template = template
            self.comment = comment
            self.active = active
            self.headers = headers
        }
    }
}
