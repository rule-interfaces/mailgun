public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Aggregates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiDevicesAggregateResponse
        }
    }
}

extension MailgunContracts1.V3.Aggregates.Devices: HTTP.Interface {}

extension MailgunContracts1.V3.Aggregates.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "aggregates/devices"
    }
}
