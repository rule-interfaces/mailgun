public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.DkimManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var rotation: MailgunContracts2.V1.DkimManagement.Domains.Rotation { get }
            func rotate(name: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.DkimManagement.Domains: HTTP.Interface {}

extension MailgunContracts2.V1.DkimManagement.Domains.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dkim_management/domains"
        \.name
        "rotate"
    }
}
