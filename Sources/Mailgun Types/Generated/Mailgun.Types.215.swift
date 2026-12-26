import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelAttachment: Hashable, Sendable, JSON.Coded {
        public var filename: String?
        @Named("content-type")
        public var contentType: String?
        public var size: Int32?

        public init(filename: String? = nil, contentType: String? = nil, size: Int32? = nil) {
            self.filename = filename
            self.contentType = contentType
            self.size = size
        }
    }
}
