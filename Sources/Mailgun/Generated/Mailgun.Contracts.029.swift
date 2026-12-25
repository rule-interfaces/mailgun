public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Ips {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            var all: Mailgun.API.V3.Ips.Details.All { get }
        }
    }
}

extension Mailgun.API.V3.Ips.Details: HTTP.Interface {}

extension Mailgun.API.V3.Ips {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subaccounts: Subaccounts.Interface, Sendable {
        public protocol Interface {
            func update() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Ips.Subaccounts: HTTP.Interface {}

extension Mailgun.API.V3.Ips.Subaccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/ips/subaccounts"
    }
}
