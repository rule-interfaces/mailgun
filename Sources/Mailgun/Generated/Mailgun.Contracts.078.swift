public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Address {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var threshold: Mailgun.API.V3.Address.Public.Threshold { get }
        }
    }
}

extension Mailgun.API.V3.Address.Public: HTTP.Interface {}

extension Mailgun.API.V3.Address.Platform {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threshold: Threshold.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiGetThresholdResp
        }
    }
}

extension Mailgun.API.V3.Address.Platform.Threshold: HTTP.Interface {}

extension Mailgun.API.V3.Address.Platform.Threshold.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/address/platform/threshold"
    }
}
