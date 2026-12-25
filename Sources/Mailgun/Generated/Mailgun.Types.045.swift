public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBlackbookApiInsertWhitelistRecordResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: String
        public var value: String

        public init(message: String, type: String, value: String) {
            self.message = message
            self.type = type
            self.value = value
        }
    }
}
