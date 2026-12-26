public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelGeoLocation: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var region: String?
        public var timezone: String?

        public init(city: String? = nil, country: String? = nil, region: String? = nil, timezone: String? = nil) {
            self.city = city
            self.country = country
            self.region = region
            self.timezone = timezone
        }
    }
}
