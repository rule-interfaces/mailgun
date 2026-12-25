public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunValidationsApiListPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var previews: [Mailgun.GithubComMailgunValidationsModelsPreview]

        public init(previews: [Mailgun.GithubComMailgunValidationsModelsPreview]) {
            self.previews = previews
        }
    }
}
