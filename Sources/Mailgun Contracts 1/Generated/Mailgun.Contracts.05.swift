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

extension MailgunContracts1.V3.Domains.Tracking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unsubscribe: Unsubscribe.Interface, Sendable {
        public protocol Interface {
            func replace(
                name: String,
                _ request: MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingUnsubscribeResp
        }
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Unsubscribe: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.name
        "tracking/unsubscribe"
        HTTP.Body.multipart(MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Unsubscribe {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var active: Bool?
        public var htmlFooter: String?
        public var textFooter: String?

        public init(active: Bool? = nil, htmlFooter: String? = nil, textFooter: String? = nil) {
            self.active = active
            self.htmlFooter = htmlFooter
            self.textFooter = textFooter
        }
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(active: values.active, htmlFooter: values.htmlFooter, textFooter: values.textFooter)
    }

    public var values: Values { .init(active: active, htmlFooter: htmlFooter, textFooter: textFooter) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var htmlFooter: String?
        public var textFooter: String?

        public init(active: Bool? = nil, htmlFooter: String? = nil, textFooter: String? = nil) {
            self.active = active
            self.htmlFooter = htmlFooter
            self.textFooter = textFooter
        }
    }
}
