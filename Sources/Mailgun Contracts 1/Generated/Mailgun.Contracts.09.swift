public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendingQueues: SendingQueues.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp
        }
    }
}

extension MailgunContracts1.V3.Domains.SendingQueues: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.SendingQueues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.name
        "sending_queues"
    }
}
