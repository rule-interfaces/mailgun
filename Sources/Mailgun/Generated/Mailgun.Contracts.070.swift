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

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var versions: Mailgun.API.V3.Templates.Versions { get }
            var copy: Mailgun.API.V3.Templates.Copy { get }
            var rename: Mailgun.API.V3.Templates.Rename { get }
            func get(domainName: String, _ query: Mailgun.API.V3.Templates.Request.GetDomainNameQueryQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse
            func create(domainName: String, _ request: Mailgun.API.V3.Templates.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse
            func delete(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func get(
                domainName: String,
                templateName: String,
                _ query: Mailgun.API.V3.Templates.Request.GetDomainNameTemplateNameQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse
            func replace(
                domainName: String,
                templateName: String,
                _ request: Mailgun.API.V3.Templates.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
            func delete(domainName: String, templateName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension Mailgun.API.V3.Templates: HTTP.Interface {}

extension Mailgun.API.V3.Templates.GetDomainNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "templates"
        HTTP.Query.form(Mailgun.API.V3.Templates.Request.GetDomainNameQueryQuery.self)
    }
}

extension Mailgun.API.V3.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.domainName
        "templates"
        HTTP.Body.multipart(Mailgun.API.V3.Templates.Request.Create.self)
    }
}

extension Mailgun.API.V3.Templates.DeleteDomainName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "templates"
    }
}

extension Mailgun.API.V3.Templates.GetDomainNameTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "templates"
        \.templateName
        HTTP.Query.form(Mailgun.API.V3.Templates.Request.GetDomainNameTemplateNameQuery.self)
    }
}

extension Mailgun.API.V3.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3"
        \.domainName
        "templates"
        \.templateName
        HTTP.Body.multipart(Mailgun.API.V3.Templates.Request.Replace.self)
    }
}

extension Mailgun.API.V3.Templates.DeleteDomainNameTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "templates"
        \.templateName
    }
}

extension Mailgun.API.V3.Templates {
    public enum Request {}
}

extension Mailgun.API.V3.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainNameQueryQuery: Hashable, Sendable, Form.Coded {
        public var page: Mailgun.API.V3.Templates.Request.GetDomainNameQueryQuery.Page?
        public var limit: Int64?
        public var p: String?

        public init(page: Mailgun.API.V3.Templates.Request.GetDomainNameQueryQuery.Page? = nil, limit: Int64? = nil, p: String? = nil) {
            self.page = page
            self.limit = limit
            self.p = p
        }
    }
}

extension Mailgun.API.V3.Templates.Request {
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

extension Mailgun.API.V3.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainNameTemplateNameQuery: Hashable, Sendable, Form.Coded {
        public var active: String?

        public init(active: String? = nil) {
            self.active = active
        }
    }
}

extension Mailgun.API.V3.Templates.Request {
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

extension Mailgun.API.V3.Templates.Request.GetDomainNameQueryQuery {
    public enum Page: String, Hashable, Sendable, Form.Coded {
        case first
        case last
        case next
        case previous
    }
}
