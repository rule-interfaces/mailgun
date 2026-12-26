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

extension MailgunContracts1.V3.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var copy: MailgunContracts1.V3.Templates.Versions.Copy { get }
            func get(
                domainName: String,
                templateName: String,
                _ query: MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetVersionsPageResponse
            func create(
                domainName: String,
                templateName: String,
                _ request: MailgunContracts1.V3.Templates.Versions.Request.Create
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse
            func get(domainName: String, templateName: String, versionName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse
            func replace(
                domainName: String,
                templateName: String,
                versionName: String,
                _ request: MailgunContracts1.V3.Templates.Versions.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
            func delete(domainName: String, templateName: String, versionName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension MailgunContracts1.V3.Templates.Versions: HTTP.Interface {}

extension MailgunContracts1.V3.Templates.Versions.GetDomainNameTemplateNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/domains/{}/messages/{}", "v3/domains/{}/webhooks/{}", "v3/lists/{}/members/{}")
        "v3"
        \.domainName
        "templates"
        \.templateName
        "versions"
        HTTP.Query.form(MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery.self)
    }
}

extension MailgunContracts1.V3.Templates.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/domains/{}/messages/{}")
        "v3"
        \.domainName
        "templates"
        \.templateName
        "versions"
        HTTP.Body.multipart(MailgunContracts1.V3.Templates.Versions.Request.Create.self)
    }
}

extension MailgunContracts1.V3.Templates.Versions.GetDomainNameTemplateNameVersionName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "templates"
        \.templateName
        "versions"
        \.versionName
    }
}

extension MailgunContracts1.V3.Templates.Versions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3"
        \.domainName
        "templates"
        \.templateName
        "versions"
        \.versionName
        HTTP.Body.multipart(MailgunContracts1.V3.Templates.Versions.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Templates.Versions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "templates"
        \.templateName
        "versions"
        \.versionName
    }
}

extension MailgunContracts1.V3.Templates.Versions {
    public enum Request {}
}

extension MailgunContracts1.V3.Templates.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainNameTemplateNameQuery: Hashable, Sendable, Form.Coded {
        public var page: MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery.Page?
        public var limit: Int64?
        public var p: String?

        public init(page: MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery.Page? = nil, limit: Int64? = nil, p: String? = nil) {
            self.page = page
            self.limit = limit
            self.p = p
        }
    }
}

extension MailgunContracts1.V3.Templates.Versions.Request {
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

extension MailgunContracts1.V3.Templates.Versions.Request {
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

extension MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery.Page {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Templates.Versions.Request.GetDomainNameTemplateNameQuery {
    public enum Page: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case first
        case last
        case next
        case previous
    }
}

extension MailgunContracts1.V3.Templates.Versions.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(template: values.template, tag: values.tag, comment: values.comment, active: values.active, headers: values.headers)
    }

    public var values: Values { .init(template: template, tag: tag, comment: comment, active: active, headers: headers) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Templates.Versions.Request.Create {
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

extension MailgunContracts1.V3.Templates.Versions.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(template: values.template, comment: values.comment, active: values.active, headers: values.headers)
    }

    public var values: Values { .init(template: template, comment: comment, active: active, headers: headers) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Templates.Versions.Request.Replace {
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
