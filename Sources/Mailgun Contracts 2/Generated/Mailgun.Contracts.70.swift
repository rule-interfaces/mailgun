public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V5.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: MailgunContracts2.V5.Accounts.Features.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess
        }
    }
}

extension MailgunContracts2.V5.Accounts.Features: HTTP.Interface {}

extension MailgunContracts2.V5.Accounts.Features.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v5/accounts/features"
        HTTP.Body.form(MailgunContracts2.V5.Accounts.Features.Request.Replace.self)
    }
}

extension MailgunContracts2.V5.Accounts.Features {
    public enum Request {}
}

extension MailgunContracts2.V5.Accounts.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Replace: Hashable, Sendable, Form.Coded {
        public var webhooksRedactPii: String?
        public var aiInsights: String?
        public var spamContentCheckAiAnalysis: String?

        public init(webhooksRedactPii: String? = nil, aiInsights: String? = nil, spamContentCheckAiAnalysis: String? = nil) {
            self.webhooksRedactPii = webhooksRedactPii
            self.aiInsights = aiInsights
            self.spamContentCheckAiAnalysis = spamContentCheckAiAnalysis
        }
    }
}
