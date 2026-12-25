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

extension Mailgun.API.V3.Domains.Tracking {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Open: Open.Interface, Sendable {
        public protocol Interface {
            func replace(
                name: String,
                _ request: Mailgun.API.V3.Domains.Tracking.Open.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp
        }
    }
}

extension Mailgun.API.V3.Domains.Tracking.Open: HTTP.Interface {}

extension Mailgun.API.V3.Domains.Tracking.Open.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.name
        "tracking/open"
        HTTP.Body.multipart(Mailgun.API.V3.Domains.Tracking.Open.Request.Replace.self)
    }
}

extension Mailgun.API.V3.Domains.Tracking.Open {
    public enum Request {}
}

extension Mailgun.API.V3.Domains.Tracking.Open.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var active: Bool?
        public var placeAtTheTop: Bool?

        public init(active: Bool? = nil, placeAtTheTop: Bool? = nil) {
            self.active = active
            self.placeAtTheTop = placeAtTheTop
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(active: values.active, placeAtTheTop: values.placeAtTheTop)
        }

        public var values: Values { .init(active: active, placeAtTheTop: placeAtTheTop) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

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
}
