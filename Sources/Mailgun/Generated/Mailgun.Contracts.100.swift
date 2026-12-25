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

extension Mailgun.API.V1.DkimManagement.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotation: Rotation.Interface, Sendable {
        public protocol Interface {
            func replace(name: String, _ request: Mailgun.API.V1.DkimManagement.Domains.Rotation.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPendulumApiDomainResponse
        }
    }
}

extension Mailgun.API.V1.DkimManagement.Domains.Rotation: HTTP.Interface {}

extension Mailgun.API.V1.DkimManagement.Domains.Rotation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/dkim_management/domains"
        \.name
        "rotation"
        HTTP.Body.multipart(Mailgun.API.V1.DkimManagement.Domains.Rotation.Request.Replace.self)
    }
}

extension Mailgun.API.V1.DkimManagement.Domains.Rotation {
    public enum Request {}
}

extension Mailgun.API.V1.DkimManagement.Domains.Rotation.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var rotationEnabled: Bool
        public var rotationInterval: String?

        public init(rotationEnabled: Bool, rotationInterval: String? = nil) {
            self.rotationEnabled = rotationEnabled
            self.rotationInterval = rotationInterval
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(rotationEnabled: values.rotationEnabled, rotationInterval: values.rotationInterval)
        }

        public var values: Values { .init(rotationEnabled: rotationEnabled, rotationInterval: rotationInterval) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var rotationEnabled: Bool
            public var rotationInterval: String?

            public init(rotationEnabled: Bool, rotationInterval: String? = nil) {
                self.rotationEnabled = rotationEnabled
                self.rotationInterval = rotationInterval
            }
        }
    }
}
