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

extension Mailgun.API.V4 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var versions: Mailgun.API.V4.Templates.Versions { get }
            var copy: Mailgun.API.V4.Templates.Copy { get }
            var rename: Mailgun.API.V4.Templates.Rename { get }
            func get(_ query: Mailgun.API.V4.Templates.Request.GetQueryQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse
            func create(_ request: Mailgun.API.V4.Templates.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse
            func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func get(
                templateName: String,
                _ query: Mailgun.API.V4.Templates.Request.GetTemplateNameQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse
            func replace(
                templateName: String,
                _ request: Mailgun.API.V4.Templates.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
            func delete(templateName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension Mailgun.API.V4.Templates: HTTP.Interface {}

extension Mailgun.API.V4.Templates.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        HTTP.Query.form(Mailgun.API.V4.Templates.Request.GetQueryQuery.self)
    }
}

extension Mailgun.API.V4.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/templates"
        HTTP.Body.multipart(Mailgun.API.V4.Templates.Request.Create.self)
    }
}

extension Mailgun.API.V4.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/templates"
    }
}

extension Mailgun.API.V4.Templates.GetTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/templates"
        \.templateName
        HTTP.Query.form(Mailgun.API.V4.Templates.Request.GetTemplateNameQuery.self)
    }
}

extension Mailgun.API.V4.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/templates"
        \.templateName
        HTTP.Body.multipart(Mailgun.API.V4.Templates.Request.Replace.self)
    }
}

extension Mailgun.API.V4.Templates.DeleteTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/templates"
        \.templateName
    }
}

extension Mailgun.API.V4.Templates {
    public enum Request {}
}

extension Mailgun.API.V4.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var page: Mailgun.API.V4.Templates.Request.GetQueryQuery.Page?
        public var limit: Int64?
        public var p: String?

        public init(page: Mailgun.API.V4.Templates.Request.GetQueryQuery.Page? = nil, limit: Int64? = nil, p: String? = nil) {
            self.page = page
            self.limit = limit
            self.p = p
        }
    }
}

extension Mailgun.API.V4.Templates.Request {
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

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(name: values.name, description: values.description, createdBy: values.createdBy, template: values.template, tag: values.tag, comment: values.comment, headers: values.headers)
        }

        public var values: Values { .init(name: name, description: description, createdBy: createdBy, template: template, tag: tag, comment: comment, headers: headers) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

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
}

extension Mailgun.API.V4.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTemplateNameQuery: Hashable, Sendable, Form.Coded {
        public var active: String?

        public init(active: String? = nil) {
            self.active = active
        }
    }
}

extension Mailgun.API.V4.Templates.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var description: String

        public init(description: String) {
            self.description = description
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(description: values.description)
        }

        public var values: Values { .init(description: description) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var description: String

            public init(description: String) {
                self.description = description
            }
        }
    }
}

extension Mailgun.API.V4.Templates.Request.GetQueryQuery {
    public enum Page: String, Hashable, Sendable, Form.Coded {
        case first
        case last
        case next
        case previous
    }
}
