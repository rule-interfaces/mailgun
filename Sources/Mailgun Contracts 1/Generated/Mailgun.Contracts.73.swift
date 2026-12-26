public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts1.V3.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func replace(
                domainName: String,
                templateName: String,
                _ request: MailgunContracts1.V3.Templates.Copy.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiTemplateCopyResponse
        }
    }
}

extension MailgunContracts1.V3.Templates.Copy: HTTP.Interface {}

extension MailgunContracts1.V3.Templates.Copy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("v3/domains/{}/credentials/{}", "v3/domains/{}/webhooks/{}", "v3/ip_pools/{}/ips/{}", "v3/lists/{}/members/{}")
        "v3"
        \.domainName
        "templates"
        \.templateName
        "copy"
        HTTP.Body.json(MailgunContracts1.V3.Templates.Copy.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Templates.Copy {
    public enum Request {}
}

extension MailgunContracts1.V3.Templates.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var requests: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest]
        public var sourceVersions: [String]?

        public init(requests: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest], sourceVersions: [String]? = nil) {
            self.requests = requests
            self.sourceVersions = sourceVersions
        }
    }
}
