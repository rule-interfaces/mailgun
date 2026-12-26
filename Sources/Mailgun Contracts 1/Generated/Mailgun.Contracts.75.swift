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

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var versions: MailgunContracts1.V3.Templates.Versions { get }
            var copy: MailgunContracts1.V3.Templates.Copy { get }
            var rename: MailgunContracts1.V3.Templates.Rename { get }
            func get(domainName: String, _ query: MailgunContracts1.V3.Templates.Request.GetDomainNameQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse
            func create(
                domainName: String,
                _ request: MailgunContracts1.V3.Templates.Request.Create
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse
            func delete(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func get(
                domainName: String,
                templateName: String,
                _ query: MailgunContracts1.V3.Templates.Request.GetDomainNameTemplateNameQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse
            func replace(
                domainName: String,
                templateName: String,
                _ request: MailgunContracts1.V3.Templates.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
            func delete(domainName: String, templateName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension MailgunContracts1.V3.Templates: HTTP.Interface {}

extension MailgunContracts1.V3.Templates.GetDomainNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/ips/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "templates"
        HTTP.Query.form(MailgunContracts1.V3.Templates.Request.GetDomainNameQuery.self)
    }
}

extension MailgunContracts1.V3.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/ip_warmups/{}")
        "v3"
        \.domainName
        "templates"
        HTTP.Body.multipart(MailgunContracts1.V3.Templates.Request.Create.self)
    }
}

extension MailgunContracts1.V3.Templates.DeleteDomainName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}", "v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "templates"
    }
}

extension MailgunContracts1.V3.Templates.GetDomainNameTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "v3/domains/{}/credentials",
            "v3/domains/{}/sending_queues",
            "v3/domains/{}/tracking",
            "v3/domains/{}/webhooks",
            "v3/ip_pools/{}/domains",
            "v3/ips/{}/domains",
            "v3/lists/{}/members",
            "v3/lists/{}/validate"
        )
        "v3"
        \.domainName
        "templates"
        \.templateName
        HTTP.Query.form(MailgunContracts1.V3.Templates.Request.GetDomainNameTemplateNameQuery.self)
    }
}

extension MailgunContracts1.V3.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("v3/domains/{}/dkim_authority", "v3/domains/{}/dkim_selector", "v3/ip_pools/{}/delegate")
        "v3"
        \.domainName
        "templates"
        \.templateName
        HTTP.Body.multipart(MailgunContracts1.V3.Templates.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Templates.DeleteDomainNameTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}/credentials", "v3/domains/{}/dynamic_pools", "v3/ip_pools/{}/delegate", "v3/ips/{}/domains", "v3/lists/{}/validate")
        "v3"
        \.domainName
        "templates"
        \.templateName
    }
}

extension MailgunContracts1.V3.Templates {
    public enum Request {}
}

extension MailgunContracts1.V3.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainNameQuery: Hashable, Sendable, Form.Coded {
        public var page: MailgunContracts1.V3.Templates.Request.GetDomainNameQuery.Page?
        public var limit: Int64?
        public var p: String?

        public init(page: MailgunContracts1.V3.Templates.Request.GetDomainNameQuery.Page? = nil, limit: Int64? = nil, p: String? = nil) {
            self.page = page
            self.limit = limit
            self.p = p
        }
    }
}

extension MailgunContracts1.V3.Templates.Request {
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

extension MailgunContracts1.V3.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainNameTemplateNameQuery: Hashable, Sendable, Form.Coded {
        public var active: String?

        public init(active: String? = nil) {
            self.active = active
        }
    }
}

extension MailgunContracts1.V3.Templates.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}

extension MailgunContracts1.V3.Templates.Request.GetDomainNameQuery.Page {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Templates.Request.GetDomainNameQuery {
    public enum Page: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case first
        case last
        case next
        case previous
    }
}

extension MailgunContracts1.V3.Templates.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(name: values.name, description: values.description, createdBy: values.createdBy, template: values.template, tag: values.tag, comment: values.comment, headers: values.headers)
    }

    public var values: Values { .init(name: name, description: description, createdBy: createdBy, template: template, tag: tag, comment: comment, headers: headers) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Templates.Request.Create {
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

extension MailgunContracts1.V3.Templates.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(description: values.description)
    }

    public var values: Values { .init(description: description) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Templates.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}
