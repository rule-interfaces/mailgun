public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.DynamicPools.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Mailgun.Failure) -> [String: JSON]
        }
    }
}

extension MailgunContracts2.V1.DynamicPools.Domains.Preview: HTTP.Interface {}

extension MailgunContracts2.V1.DynamicPools.Domains.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dynamic_pools/domains"
        \.name
        "preview"
    }
}
