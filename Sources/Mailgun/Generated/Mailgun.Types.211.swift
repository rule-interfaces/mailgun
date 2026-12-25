import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelMailingList: Hashable, Sendable, JSON.Coded {
        public var address: String?
        @Named("list-id")
        public var listId: String?
        public var sid: String?

        public init(address: String? = nil, listId: String? = nil, sid: String? = nil) {
            self.address = address
            self.listId = listId
            self.sid = sid
        }
    }
}
