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
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func get(domainName: String, storageKey: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunInfluxHttpapiGetMessageResponseBasicExample
            func update(domainName: String, storageKey: String, _ request: MailgunContracts1.V3.Domains.Messages.Request.Update) async throws(Mailgun.Failure) -> Mailgun.Queued
        }
    }
}

extension MailgunContracts1.V3.Domains.Messages: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domainName
        "messages"
        \.storageKey
    }
}

extension MailgunContracts1.V3.Domains.Messages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/domains"
        \.domainName
        "messages"
        \.storageKey
        HTTP.Body.multipart(MailgunContracts1.V3.Domains.Messages.Request.Update.self)
    }
}

extension MailgunContracts1.V3.Domains.Messages {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.Messages.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var to: String

        public init(to: String) {
            self.to = to
        }
    }
}

extension MailgunContracts1.V3.Domains.Messages.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(to: values.to)
    }

    public var values: Values { .init(to: to) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Domains.Messages.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var to: String

        public init(to: String) {
            self.to = to
        }
    }
}
