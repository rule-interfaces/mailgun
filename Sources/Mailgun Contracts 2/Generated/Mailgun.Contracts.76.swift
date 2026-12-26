public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V5.Sandbox {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthRecipients: AuthRecipients.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> MailgunContracts2.V5.Sandbox.AuthRecipients.Reply.Get
            func create(_ query: MailgunContracts2.V5.Sandbox.AuthRecipients.Request.CreateQuery) async throws(Mailgun.Failure) -> MailgunContracts2.V5.Sandbox.AuthRecipients.Reply.Create
            func delete(email: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage
        }
    }
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients: HTTP.Interface {}

extension MailgunContracts2.V5.Sandbox.AuthRecipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/sandbox/auth_recipients"
    }
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v5/sandbox/auth_recipients"
        HTTP.Query.form(MailgunContracts2.V5.Sandbox.AuthRecipients.Request.CreateQuery.self)
    }
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v5/sandbox/auth_recipients"
        \.email
    }
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients {
    public enum Request {}
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients {
    public enum Reply {}
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var recipients: [Mailgun.GithubComMailgunAccountsApiRecipientResponse]?

        public init(recipients: [Mailgun.GithubComMailgunAccountsApiRecipientResponse]? = nil) {
            self.recipients = recipients
        }
    }
}

extension MailgunContracts2.V5.Sandbox.AuthRecipients.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipient: Mailgun.GithubComMailgunAccountsApiRecipientResponse?

        public init(recipient: Mailgun.GithubComMailgunAccountsApiRecipientResponse? = nil) {
            self.recipient = recipient
        }
    }
}
