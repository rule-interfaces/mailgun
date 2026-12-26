public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelTagsTagItem: Hashable, Sendable, JSON.Coded {
        public var tag: String
        public var description: String
        @Named("first-seen")
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("last-seen")
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(tag: String, description: String, firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.tag = tag
            self.description = description
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
        }
    }
}
