public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V4.Templates {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func replace(templateName: String, _ request: Mailgun.API.V4.Templates.Copy.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiTemplateCopyResponse
        }
    }
}

extension Mailgun.API.V4.Templates.Copy: HTTP.Interface {}

extension Mailgun.API.V4.Templates.Copy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/templates"
        \.templateName
        "copy"
        HTTP.Body.json(Mailgun.API.V4.Templates.Copy.Request.Replace.self)
    }
}

extension Mailgun.API.V4.Templates.Copy {
    public enum Request {}
}

extension Mailgun.API.V4.Templates.Copy.Request {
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
