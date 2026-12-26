public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiVersionUpdate: Hashable, Sendable, JSON.Coded {
        public var tag: String

        public init(tag: String) {
            self.tag = tag
        }
    }
}
