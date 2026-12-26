public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp
            func create(domain: String, _ request: MailgunContracts1.V3.Domains.Webhooks.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp
            func get(domainName: String, webhookName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainWebhookResp
            func replace(
                domainName: String,
                webhookName: String,
                _ request: MailgunContracts1.V3.Domains.Webhooks.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp
            func delete(domainName: String, webhookName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp
        }
    }
}

extension MailgunContracts1.V3.Domains.Webhooks: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Webhooks.GetDomain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domain
        "webhooks"
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/domains"
        \.domain
        "webhooks"
        HTTP.Body.multipart(MailgunContracts1.V3.Domains.Webhooks.Request.Create.self)
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.GetDomainName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domainName
        "webhooks"
        \.webhookName
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.domainName
        "webhooks"
        \.webhookName
        HTTP.Body.multipart(MailgunContracts1.V3.Domains.Webhooks.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/domains"
        \.domainName
        "webhooks"
        \.webhookName
    }
}

extension MailgunContracts1.V3.Domains.Webhooks {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.Webhooks.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var id: MailgunContracts1.V3.Domains.Webhooks.Request.Create.Values.Id
        public var url: String

        public init(id: MailgunContracts1.V3.Domains.Webhooks.Request.Create.Values.Id, url: String) {
            self.id = id
            self.url = url
        }
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Request.Create.Values.Id {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Domains.Webhooks.Request.Create.Values {
    public enum Id: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accepted
        case clicked
        case opened
        case unsubscribed
        case delivered
        case permanentFail = "permanent_fail"
        case temporaryFail = "temporary_fail"
        case complained
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(id: values.id, url: values.url)
    }

    public var values: Values { .init(id: id, url: url) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var id: MailgunContracts1.V3.Domains.Webhooks.Request.Create.Values.Id
        public var url: String

        public init(id: MailgunContracts1.V3.Domains.Webhooks.Request.Create.Values.Id, url: String) {
            self.id = id
            self.url = url
        }
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(url: values.url)
    }

    public var values: Values { .init(url: url) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Domains.Webhooks.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
