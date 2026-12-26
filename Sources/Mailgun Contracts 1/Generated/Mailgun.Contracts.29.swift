public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Ips.Request {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct New: New.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> String
            func create() async throws(Mailgun.Failure) -> String
        }
    }
}

extension MailgunContracts1.V3.Ips.Request.New: HTTP.Interface {}

extension MailgunContracts1.V3.Ips.Request.New.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/request/new"
    }
}

extension MailgunContracts1.V3.Ips.Request.New.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips/request/new"
    }
}
