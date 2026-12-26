public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var dynamicPools: MailgunContracts1.V3.Domains.All.DynamicPools { get }
        }
    }
}

extension MailgunContracts1.V3.Domains.All: HTTP.Interface {}
