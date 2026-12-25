public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V4.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func create(domain: String, _ request: Mailgun.API.V4.Domains.Webhooks.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp
            func replace(domain: String, _ request: Mailgun.API.V4.Domains.Webhooks.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp
            func delete(domain: String, _ query: Mailgun.API.V4.Domains.Webhooks.Request.DeleteQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp
        }
    }
}

extension Mailgun.API.V4.Domains.Webhooks: HTTP.Interface {}

extension Mailgun.API.V4.Domains.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/domains"
        \.domain
        "webhooks"
        HTTP.Body.form(Mailgun.API.V4.Domains.Webhooks.Request.Create.self)
    }
}

extension Mailgun.API.V4.Domains.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/domains"
        \.domain
        "webhooks"
        HTTP.Body.form(Mailgun.API.V4.Domains.Webhooks.Request.Replace.self)
    }
}

extension Mailgun.API.V4.Domains.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/domains"
        \.domain
        "webhooks"
        HTTP.Query.form(Mailgun.API.V4.Domains.Webhooks.Request.DeleteQuery.self)
    }
}

extension Mailgun.API.V4.Domains.Webhooks {
    public enum Request {}
}

extension Mailgun.API.V4.Domains.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var url: String
        public var eventTypes: Mailgun.API.V4.Domains.Webhooks.Request.Create.EventTypes

        public init(url: String, eventTypes: Mailgun.API.V4.Domains.Webhooks.Request.Create.EventTypes) {
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension Mailgun.API.V4.Domains.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Replace: Hashable, Sendable, Form.Coded {
        public var url: String
        public var eventTypes: Mailgun.API.V4.Domains.Webhooks.Request.Replace.EventTypes

        public init(url: String, eventTypes: Mailgun.API.V4.Domains.Webhooks.Request.Replace.EventTypes) {
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension Mailgun.API.V4.Domains.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var url: [String]

        public init(url: [String]) {
            self.url = url
        }
    }
}

extension Mailgun.API.V4.Domains.Webhooks.Request.Create {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded {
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

extension Mailgun.API.V4.Domains.Webhooks.Request.Replace {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded {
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
