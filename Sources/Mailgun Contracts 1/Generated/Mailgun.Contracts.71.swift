public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Templates.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func replace(
                domainName: String,
                templateName: String,
                versionName: String,
                newVersionName: String,
                _ query: MailgunContracts1.V3.Templates.Versions.Copy.Request.ReplaceQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiVersionCopyResponse
        }
    }
}

extension MailgunContracts1.V3.Templates.Versions.Copy: HTTP.Interface {}

extension MailgunContracts1.V3.Templates.Versions.Copy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3"
        \.domainName
        "templates"
        \.templateName
        "versions"
        \.versionName
        "copy"
        \.newVersionName
        HTTP.Query.form(MailgunContracts1.V3.Templates.Versions.Copy.Request.ReplaceQuery.self)
    }
}

extension MailgunContracts1.V3.Templates.Versions.Copy {
    public enum Request {}
}

extension MailgunContracts1.V3.Templates.Versions.Copy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}
