public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Mailgun_Types

extension MailgunContracts2.V4.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func create(domain: String, _ request: MailgunContracts2.V4.Domains.Webhooks.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp
            func replace(
                domain: String,
                _ request: MailgunContracts2.V4.Domains.Webhooks.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp
            func delete(
                domain: String,
                _ query: MailgunContracts2.V4.Domains.Webhooks.Request.DeleteQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp
        }
    }
}

extension MailgunContracts2.V4.Domains.Webhooks: HTTP.Interface {}

extension MailgunContracts2.V4.Domains.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/domains"
        \.domain
        "webhooks"
        HTTP.Body.form(MailgunContracts2.V4.Domains.Webhooks.Request.Create.self)
    }
}

extension MailgunContracts2.V4.Domains.Webhooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/domains"
        \.domain
        "webhooks"
        HTTP.Body.form(MailgunContracts2.V4.Domains.Webhooks.Request.Replace.self)
    }
}

extension MailgunContracts2.V4.Domains.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v4/domains"
        \.domain
        "webhooks"
        HTTP.Query.form(MailgunContracts2.V4.Domains.Webhooks.Request.DeleteQuery.self).atLeast(1, "url") { $0.url.count }
    }
}

extension MailgunContracts2.V4.Domains.Webhooks {
    public enum Request {}
}

extension MailgunContracts2.V4.Domains.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var url: String
        public var eventTypes: MailgunContracts2.V4.Domains.Webhooks.Request.Create.EventTypes

        public init(url: String, eventTypes: MailgunContracts2.V4.Domains.Webhooks.Request.Create.EventTypes) {
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension MailgunContracts2.V4.Domains.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Replace: Hashable, Sendable, Form.Coded {
        public var url: String
        public var eventTypes: MailgunContracts2.V4.Domains.Webhooks.Request.Replace.EventTypes

        public init(url: String, eventTypes: MailgunContracts2.V4.Domains.Webhooks.Request.Replace.EventTypes) {
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension MailgunContracts2.V4.Domains.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var url: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]

        public init(url: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]) {
            self.url = url
        }
    }
}

extension MailgunContracts2.V4.Domains.Webhooks.Request.Create.EventTypes {
    public var description: String { rawValue }
}

extension MailgunContracts2.V4.Domains.Webhooks.Request.Create {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension MailgunContracts2.V4.Domains.Webhooks.Request.Replace.EventTypes {
    public var description: String { rawValue }
}

extension MailgunContracts2.V4.Domains.Webhooks.Request.Replace {
    public enum EventTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
