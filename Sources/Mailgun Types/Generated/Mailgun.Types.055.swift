public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var template: Mailgun.GithubComMailgunTempleModelTemplate?

        public init(message: String, template: Mailgun.GithubComMailgunTempleModelTemplate? = nil) {
            self.message = message
            self.template = template
        }
    }
}
