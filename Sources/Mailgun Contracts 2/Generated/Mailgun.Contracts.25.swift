public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.DynamicPools.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchModelHistoryRecord
        }
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.History: HTTP.Interface {}

extension MailgunContracts2.V1.DynamicPools.Domains.History.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dynamic_pools/domains"
        \.name
        "history"
    }
}
