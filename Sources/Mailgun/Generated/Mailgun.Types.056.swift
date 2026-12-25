public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var template: Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse.Template

        public init(message: String, template: Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse.Template) {
            self.message = message
            self.template = template
        }
    }
}

extension Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var version: Mailgun.GithubComMailgunTempleHttpapiVersionUpdate?

        public init(name: String, version: Mailgun.GithubComMailgunTempleHttpapiVersionUpdate? = nil) {
            self.name = name
            self.version = version
        }
    }
}
