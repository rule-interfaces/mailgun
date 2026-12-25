public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Aggregates {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Countries: Countries.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiCountriesAggregateResponse
        }
    }
}

extension Mailgun.API.V3.Aggregates.Countries: HTTP.Interface {}

extension Mailgun.API.V3.Aggregates.Countries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domain
        "aggregates/countries"
    }
}
