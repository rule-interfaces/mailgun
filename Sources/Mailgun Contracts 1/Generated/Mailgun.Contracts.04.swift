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
    public struct Open: Open.Interface, Sendable {
        public protocol Interface {
            func replace(
                name: String,
                _ request: MailgunContracts1.V3.Domains.Tracking.Open.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp
        }
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Open: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Tracking.Open.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.name
        "tracking/open"
        HTTP.Body.multipart(MailgunContracts1.V3.Domains.Tracking.Open.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Open {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.Tracking.Open.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var active: Bool?
        public var placeAtTheTop: Bool?

        public init(active: Bool? = nil, placeAtTheTop: Bool? = nil) {
            self.active = active
            self.placeAtTheTop = placeAtTheTop
        }
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Open.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(active: values.active, placeAtTheTop: values.placeAtTheTop)
    }

    public var values: Values { .init(active: active, placeAtTheTop: placeAtTheTop) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Domains.Tracking.Open.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var placeAtTheTop: Bool?

        public init(active: Bool? = nil, placeAtTheTop: Bool? = nil) {
            self.active = active
            self.placeAtTheTop = placeAtTheTop
        }
    }
}
