public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Domains.All {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicPools: DynamicPools.Interface, Sendable {
        public protocol Interface {
            var enroll: MailgunContracts1.V3.Domains.All.DynamicPools.Enroll { get }
        }
    }
}

extension MailgunContracts1.V3.Domains.All.DynamicPools: HTTP.Interface {}
