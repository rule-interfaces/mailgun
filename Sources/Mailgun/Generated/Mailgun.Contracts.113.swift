public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V1.Analytics.Tags {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTagsApiPkgApiModelTagLimitCountResponse
        }
    }
}

extension Mailgun.API.V1.Analytics.Tags.Limits: HTTP.Interface {}

extension Mailgun.API.V1.Analytics.Tags.Limits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/analytics/tags/limits"
    }
}
