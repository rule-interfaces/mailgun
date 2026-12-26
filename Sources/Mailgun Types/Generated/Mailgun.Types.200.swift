import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelAccount: Hashable, Sendable, JSON.Coded {
        @Named("parent-id")
        public var parentId: String?
        public var id: String?

        public init(parentId: String? = nil, id: String? = nil) {
            self.parentId = parentId
            self.id = id
        }
    }
}
