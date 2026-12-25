import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScaffoldHttpapiPagingPagingURLs: Hashable, Sendable, JSON.Coded {
        @Named("Next")
        public var next: String
        @Named("Previous")
        public var previous: String
        @Named("First")
        public var first: String
        @Named("Last")
        public var last: String

        public init(next: String, previous: String, first: String, last: String) {
            self.next = next
            self.previous = previous
            self.first = first
            self.last = last
        }
    }
}
