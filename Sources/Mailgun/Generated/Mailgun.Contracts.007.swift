import Coder_Macros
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

extension Mailgun.API.V3.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DkimAuthority: DkimAuthority.Interface, Sendable {
        public protocol Interface {
            func replace(name: String, _ request: Mailgun.API.V3.Domains.DkimAuthority.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiReassignDkimAuthorityResp
        }
    }
}

extension Mailgun.API.V3.Domains.DkimAuthority: HTTP.Interface {}

extension Mailgun.API.V3.Domains.DkimAuthority.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.name
        "dkim_authority"
        HTTP.Body.multipart(Mailgun.API.V3.Domains.DkimAuthority.Request.Replace.self)
    }
}

extension Mailgun.API.V3.Domains.DkimAuthority {
    public enum Request {}
}

extension Mailgun.API.V3.Domains.DkimAuthority.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var itself: Bool?

        public init(itself: Bool? = nil) {
            self.itself = itself
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(itself: values.itself)
        }

        public var values: Values { .init(itself: itself) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("self")
            public var itself: Bool?

            public init(itself: Bool? = nil) {
                self.itself = itself
            }
        }
    }
}
