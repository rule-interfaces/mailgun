import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleModelTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("createdAt")
        public var createdAt: String?
        @Named("createdBy")
        public var createdBy: String?
        public var id: String?
        public var domain: String?
        public var version: Mailgun.GithubComMailgunTempleModelVersion?
        public var versions: [Mailgun.GithubComMailgunTempleModelVersion]?

        public init(
            name: String,
            description: String? = nil,
            createdAt: String? = nil,
            createdBy: String? = nil,
            id: String? = nil,
            domain: String? = nil,
            version: Mailgun.GithubComMailgunTempleModelVersion? = nil,
            versions: [Mailgun.GithubComMailgunTempleModelVersion]? = nil
        ) {
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.domain = domain
            self.version = version
            self.versions = versions
        }
    }
}
