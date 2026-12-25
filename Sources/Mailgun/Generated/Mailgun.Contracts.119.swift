public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V1.Thresholds {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hits: Hits.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiHitListResponse
        }
    }
}

extension Mailgun.API.V1.Thresholds.Hits: HTTP.Interface {}

extension Mailgun.API.V1.Thresholds.Hits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/thresholds/hits"
    }
}
