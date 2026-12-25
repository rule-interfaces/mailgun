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
    public struct DkimSelector: DkimSelector.Interface, Sendable {
        public protocol Interface {
            func replace(name: String, _ request: Mailgun.API.V3.Domains.DkimSelector.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Domains.DkimSelector: HTTP.Interface {}

extension Mailgun.API.V3.Domains.DkimSelector.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.name
        "dkim_selector"
        HTTP.Body.multipart(Mailgun.API.V3.Domains.DkimSelector.Request.Replace.self)
    }
}

extension Mailgun.API.V3.Domains.DkimSelector {
    public enum Request {}
}

extension Mailgun.API.V3.Domains.DkimSelector.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var dkimSelector: String?

        public init(dkimSelector: String? = nil) {
            self.dkimSelector = dkimSelector
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(dkimSelector: values.dkimSelector)
        }

        public var values: Values { .init(dkimSelector: dkimSelector) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var dkimSelector: String?

            public init(dkimSelector: String? = nil) {
                self.dkimSelector = dkimSelector
            }
        }
    }
}
