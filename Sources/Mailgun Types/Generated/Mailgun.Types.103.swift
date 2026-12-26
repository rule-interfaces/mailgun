public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalSettingsDisabledChannel: Hashable, Sendable, JSON.Coded {
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: String

        public init(disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, reason: String) {
            self.disabledAt = disabledAt
            self.reason = reason
        }
    }
}
