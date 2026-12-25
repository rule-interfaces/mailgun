public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse: Hashable, Sendable, JSON.Coded {
        public var template: Mailgun.GithubComMailgunTempleModelTemplate?

        public init(template: Mailgun.GithubComMailgunTempleModelTemplate? = nil) {
            self.template = template
        }
    }
}
