public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiVersionCopyResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var version: Mailgun.GithubComMailgunTempleModelVersion?
        public var template: Mailgun.GithubComMailgunTempleModelVersion?

        public init(message: String, version: Mailgun.GithubComMailgunTempleModelVersion? = nil, template: Mailgun.GithubComMailgunTempleModelVersion? = nil) {
            self.message = message
            self.version = version
            self.template = template
        }
    }
}
