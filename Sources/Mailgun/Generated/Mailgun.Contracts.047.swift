public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var total: Mailgun.API.V3.Stats.Total { get }
            var filter: Mailgun.API.V3.Stats.Filter { get }
        }
    }
}

extension Mailgun.API.V3.Stats: HTTP.Interface {}

extension Mailgun.API.V3.Aggregates {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiProvidersAggregateResponse
        }
    }
}

extension Mailgun.API.V3.Aggregates.Providers: HTTP.Interface {}

extension Mailgun.API.V3.Aggregates.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "aggregates/providers"
    }
}
