public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelStorage: Hashable, Sendable, JSON.Coded {
        public var region: String?
        public var env: String?
        public var key: String?
        public var url: [String]?

        public init(region: String? = nil, env: String? = nil, key: String? = nil, url: [String]? = nil) {
            self.region = region
            self.env = env
            self.key = key
            self.url = url
        }
    }
}
