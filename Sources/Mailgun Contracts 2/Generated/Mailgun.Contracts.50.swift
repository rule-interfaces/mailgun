public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Alerts.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MailgunContracts2.V1.Alerts.Email.Test.Request.Create) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.Alerts.Email.Test: HTTP.Interface {}

extension MailgunContracts2.V1.Alerts.Email.Test.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/alerts/email/test"
        HTTP.Body.json(MailgunContracts2.V1.Alerts.Email.Test.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Alerts.Email.Test {
    public enum Request {}
}

extension MailgunContracts2.V1.Alerts.Email.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var emails: [String]

        public init(eventType: String, emails: [String]) {
            self.eventType = eventType
            self.emails = emails
        }
    }
}
