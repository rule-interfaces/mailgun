public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var messages: MailgunContracts1.V3.Domains.Messages { get }
            var webhooks: MailgunContracts1.V3.Domains.Webhooks { get }
            var tracking: MailgunContracts1.V3.Domains.Tracking { get }
            var dkimAuthority: MailgunContracts1.V3.Domains.DkimAuthority { get }
            var dkimSelector: MailgunContracts1.V3.Domains.DkimSelector { get }
            var sendingQueues: MailgunContracts1.V3.Domains.SendingQueues { get }
            var ips: MailgunContracts1.V3.Domains.Ips { get }
            var pool: MailgunContracts1.V3.Domains.Pool { get }
            var dynamicPools: MailgunContracts1.V3.Domains.DynamicPools { get }
            var all: MailgunContracts1.V3.Domains.All { get }
            var tag: MailgunContracts1.V3.Domains.Tag { get }
            var limits: MailgunContracts1.V3.Domains.Limits { get }
            var credentials: MailgunContracts1.V3.Domains.Credentials { get }
            func delete(name: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Domains: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/domains"
        \.name
    }
}
