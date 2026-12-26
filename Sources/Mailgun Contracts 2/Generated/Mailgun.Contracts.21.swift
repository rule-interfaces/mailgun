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

extension MailgunContracts2.V1.DkimManagement.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotation: Rotation.Interface, Sendable {
        public protocol Interface {
            func replace(
                name: String,
                _ request: MailgunContracts2.V1.DkimManagement.Domains.Rotation.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPendulumApiDomainResponse
        }
    }
}

extension MailgunContracts2.V1.DkimManagement.Domains.Rotation: HTTP.Interface {}

extension MailgunContracts2.V1.DkimManagement.Domains.Rotation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/dkim_management/domains"
        \.name
        "rotation"
        HTTP.Body.multipart(MailgunContracts2.V1.DkimManagement.Domains.Rotation.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.DkimManagement.Domains.Rotation {
    public enum Request {}
}

extension MailgunContracts2.V1.DkimManagement.Domains.Rotation.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var rotationEnabled: Bool
        public var rotationInterval: String?

        public init(rotationEnabled: Bool, rotationInterval: String? = nil) {
            self.rotationEnabled = rotationEnabled
            self.rotationInterval = rotationInterval
        }
    }
}

extension MailgunContracts2.V1.DkimManagement.Domains.Rotation.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(rotationEnabled: values.rotationEnabled, rotationInterval: values.rotationInterval)
    }

    public var values: Values { .init(rotationEnabled: rotationEnabled, rotationInterval: rotationInterval) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts2.V1.DkimManagement.Domains.Rotation.Request.Replace {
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
