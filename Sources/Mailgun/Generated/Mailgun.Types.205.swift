import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var version: String?
        @Named("is-text")
        public var isText: Bool?

        public init(name: String? = nil, version: String? = nil, isText: Bool? = nil) {
            self.name = name
            self.version = version
            self.isText = isText
        }
    }
}
