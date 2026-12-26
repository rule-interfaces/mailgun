public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.IpPools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func replace(poolId: String, ip: String) async throws(Mailgun.Failure) -> String
            func delete(poolId: String, ip: String) async throws(Mailgun.Failure) -> String
        }
    }
}

extension MailgunContracts1.V3.IpPools.Ips: HTTP.Interface {}

extension MailgunContracts1.V3.IpPools.Ips.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/ip_pools"
        \.poolId
        "ips"
        \.ip
    }
}

extension MailgunContracts1.V3.IpPools.Ips.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ip_pools"
        \.poolId
        "ips"
        \.ip
    }
}
