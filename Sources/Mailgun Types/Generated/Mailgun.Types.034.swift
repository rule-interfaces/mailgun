public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutApiCountriesAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var countries: [String: [String: Int32]]?

        public init(countries: [String: [String: Int32]]? = nil) {
            self.countries = countries
        }
    }
}
