public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rename: Rename.Interface, Sendable {
        public protocol Interface {
            func replace(templateName: String, newTemplateName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse
        }
    }
}

extension MailgunContracts2.V4.Templates.Rename: HTTP.Interface {}

extension MailgunContracts2.V4.Templates.Rename.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/templates"
        \.templateName
        "rename"
        \.newTemplateName
    }
}
