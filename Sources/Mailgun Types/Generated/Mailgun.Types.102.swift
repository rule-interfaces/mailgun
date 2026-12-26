public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalApiListAlertsEventsResp: Hashable, Sendable, JSON.Coded {
        public var events: [String]

        public init(events: [String]) {
            self.events = events
        }
    }
}
