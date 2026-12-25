public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBlackbookApiDeleteWhitelistRecordResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var value: String

        public init(message: String, value: String) {
            self.message = message
            self.value = value
        }
    }
}
