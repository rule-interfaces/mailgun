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

extension MailgunContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts2.V1.Webhooks.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhooksResp
            func create(_ request: MailgunContracts2.V1.Webhooks.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateAccountLevelWebhookResp
            func delete(_ query: MailgunContracts2.V1.Webhooks.Request.DeleteQuery) async throws(Mailgun.Failure)
            func get(webhookId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhookView
            func replace(webhookId: String, _ request: MailgunContracts2.V1.Webhooks.Request.Replace) async throws(Mailgun.Failure)
            func delete(webhookId: String) async throws(Mailgun.Failure)
        }
    }
}

extension MailgunContracts2.V1.Webhooks: HTTP.Interface {}

extension MailgunContracts2.V1.Webhooks.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        HTTP.Query.form(MailgunContracts2.V1.Webhooks.Request.GetQuery.self)
    }
}

extension MailgunContracts2.V1.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhooks"
        HTTP.Body.multipart(MailgunContracts2.V1.Webhooks.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Webhooks.DeleteQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/webhooks"
        HTTP.Query.form(MailgunContracts2.V1.Webhooks.Request.DeleteQuery.self)
    }
}

extension MailgunContracts2.V1.Webhooks.GetWebhookId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        \.webhookId
    }
}

extension MailgunContracts2.V1.Webhooks.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/webhooks"
        \.webhookId
        HTTP.Body.multipart(MailgunContracts2.V1.Webhooks.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.Webhooks.DeleteWebhookId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/webhooks"
        \.webhookId
    }
}

extension MailgunContracts2.V1.Webhooks {
    public enum Request {}
}

extension MailgunContracts2.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var webhookIds: String?

        public init(webhookIds: String? = nil) {
            self.webhookIds = webhookIds
        }
    }
}

extension MailgunContracts2.V1.Webhooks.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var eventTypes: MailgunContracts2.V1.Webhooks.Request.Create.Values.EventTypes
        public var url: String
        public var description: String?
        public var excludeSubaccounts: Bool?

        public init(eventTypes: MailgunContracts2.V1.Webhooks.Request.Create.Values.EventTypes, url: String, description: String? = nil, excludeSubaccounts: Bool? = nil) {
            self.eventTypes = eventTypes
            self.url = url
            self.description = description
            self.excludeSubaccounts = excludeSubaccounts
        }
    }
}

extension MailgunContracts2.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var webhookIds: String?
        public var all: Bool?

        public init(webhookIds: String? = nil, all: Bool? = nil) {
            self.webhookIds = webhookIds
            self.all = all
        }
    }
}

extension MailgunContracts2.V1.Webhooks.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var eventTypes: MailgunContracts2.V1.Webhooks.Request.Replace.Values.EventTypes
        public var url: String
        public var description: String?
        public var excludeSubaccounts: Bool?

        public init(eventTypes: MailgunContracts2.V1.Webhooks.Request.Replace.Values.EventTypes, url: String, description: String? = nil, excludeSubaccounts: Bool? = nil) {
            self.eventTypes = eventTypes
            self.url = url
            self.description = description
            self.excludeSubaccounts = excludeSubaccounts
        }
    }
}

extension MailgunContracts2.V1.Webhooks.Request.Create.Values.EventTypes {
    public var description: String { rawValue }
}

extension MailgunContracts2.V1.Webhooks.Request.Create.Values {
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

extension MailgunContracts2.V1.Webhooks.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(eventTypes: values.eventTypes, url: values.url, description: values.description, excludeSubaccounts: values.excludeSubaccounts)
    }

    public var values: Values { .init(eventTypes: eventTypes, url: url, description: description, excludeSubaccounts: excludeSubaccounts) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V1.Webhooks.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var eventTypes: MailgunContracts2.V1.Webhooks.Request.Create.Values.EventTypes
        public var url: String
        public var description: String?
        public var excludeSubaccounts: Bool?

        public init(eventTypes: MailgunContracts2.V1.Webhooks.Request.Create.Values.EventTypes, url: String, description: String? = nil, excludeSubaccounts: Bool? = nil) {
            self.eventTypes = eventTypes
            self.url = url
            self.description = description
            self.excludeSubaccounts = excludeSubaccounts
        }
    }
}

extension MailgunContracts2.V1.Webhooks.Request.Replace.Values.EventTypes {
    public var description: String { rawValue }
}

extension MailgunContracts2.V1.Webhooks.Request.Replace.Values {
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

extension MailgunContracts2.V1.Webhooks.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(eventTypes: values.eventTypes, url: values.url, description: values.description, excludeSubaccounts: values.excludeSubaccounts)
    }

    public var values: Values { .init(eventTypes: eventTypes, url: url, description: description, excludeSubaccounts: excludeSubaccounts) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V1.Webhooks.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var eventTypes: MailgunContracts2.V1.Webhooks.Request.Replace.Values.EventTypes
        public var url: String
        public var description: String?
        public var excludeSubaccounts: Bool?

        public init(eventTypes: MailgunContracts2.V1.Webhooks.Request.Replace.Values.EventTypes, url: String, description: String? = nil, excludeSubaccounts: Bool? = nil) {
            self.eventTypes = eventTypes
            self.url = url
            self.description = description
            self.excludeSubaccounts = excludeSubaccounts
        }
    }
}
