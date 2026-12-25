import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelTagsTagItem: Hashable, Sendable, JSON.Coded {
        public var tag: String
        public var description: String
        @Named("first-seen")
        public var firstSeen: String?
        @Named("last-seen")
        public var lastSeen: String?

        public init(tag: String, description: String, firstSeen: String? = nil, lastSeen: String? = nil) {
            self.tag = tag
            self.description = description
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
        }
    }
}
