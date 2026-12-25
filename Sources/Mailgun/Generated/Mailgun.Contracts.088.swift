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

extension Mailgun.API.V4.Templates {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var copy: Mailgun.API.V4.Templates.Versions.Copy { get }
            func get(
                templateName: String,
                _ query: Mailgun.API.V4.Templates.Versions.Request.GetTemplateNameQueryQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetVersionsPageResponse
            func create(
                templateName: String,
                _ request: Mailgun.API.V4.Templates.Versions.Request.Create
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse
            func get(templateName: String, versionName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse
            func replace(
                templateName: String,
                versionName: String,
                _ request: Mailgun.API.V4.Templates.Versions.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
            func delete(templateName: String, versionName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension Mailgun.API.V4.Templates.Versions: HTTP.Interface {}

extension Mailgun.API.V4.Templates.Versions.GetTemplateNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        \.templateName
        "versions"
        HTTP.Query.form(Mailgun.API.V4.Templates.Versions.Request.GetTemplateNameQueryQuery.self)
    }
}

extension Mailgun.API.V4.Templates.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/templates"
        \.templateName
        "versions"
        HTTP.Body.multipart(Mailgun.API.V4.Templates.Versions.Request.Create.self)
    }
}

extension Mailgun.API.V4.Templates.Versions.GetTemplateNameVersionName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        \.templateName
        "versions"
        \.versionName
    }
}

extension Mailgun.API.V4.Templates.Versions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/templates"
        \.templateName
        "versions"
        \.versionName
        HTTP.Body.multipart(Mailgun.API.V4.Templates.Versions.Request.Replace.self)
    }
}

extension Mailgun.API.V4.Templates.Versions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/templates"
        \.templateName
        "versions"
        \.versionName
    }
}

extension Mailgun.API.V4.Templates.Versions {
    public enum Request {}
}

extension Mailgun.API.V4.Templates.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTemplateNameQueryQuery: Hashable, Sendable, Form.Coded {
        public var page: Mailgun.API.V4.Templates.Versions.Request.GetTemplateNameQueryQuery.Page?
        public var limit: Int64?
        public var p: String?

        public init(page: Mailgun.API.V4.Templates.Versions.Request.GetTemplateNameQueryQuery.Page? = nil, limit: Int64? = nil, p: String? = nil) {
            self.page = page
            self.limit = limit
            self.p = p
        }
    }
}

extension Mailgun.API.V4.Templates.Versions.Request {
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

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(template: values.template, tag: values.tag, comment: values.comment, active: values.active, headers: values.headers)
        }

        public var values: Values { .init(template: template, tag: tag, comment: comment, active: active, headers: headers) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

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
}

extension Mailgun.API.V4.Templates.Versions.Request {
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

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(template: values.template, comment: values.comment, active: values.active, headers: values.headers)
        }

        public var values: Values { .init(template: template, comment: comment, active: active, headers: headers) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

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
}

extension Mailgun.API.V4.Templates.Versions.Request.GetTemplateNameQueryQuery {
    public enum Page: String, Hashable, Sendable, Form.Coded {
        case first
        case last
        case next
        case previous
    }
}
