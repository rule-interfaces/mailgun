import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleModelVersion: Hashable, Sendable, JSON.Coded {
        public var tag: String
        public var engine: String
        public var mjml: String
        @Named("createdAt")
        public var createdAt: String
        public var comment: String
        public var active: Bool
        public var id: String
        public var template: String?
        public var headers: [String: String]?

        public init(tag: String, engine: String, mjml: String, createdAt: String, comment: String, active: Bool, id: String, template: String? = nil, headers: [String: String]? = nil) {
            self.tag = tag
            self.engine = engine
            self.mjml = mjml
            self.createdAt = createdAt
            self.comment = comment
            self.active = active
            self.id = id
            self.template = template
            self.headers = headers
        }
    }
}
