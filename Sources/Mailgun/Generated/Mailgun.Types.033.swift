public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutApiDevicesAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var devices: [String: [String: Int64]]?

        public init(devices: [String: [String: Int64]]? = nil) {
            self.devices = devices
        }
    }
}
