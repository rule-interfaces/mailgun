public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicPools: DynamicPools.Interface, Sendable {
        public protocol Interface {
            var domains: MailgunContracts2.V1.DynamicPools.Domains { get }
            var history: MailgunContracts2.V1.DynamicPools.History { get }
        }
    }
}

extension MailgunContracts2.V1.DynamicPools: HTTP.Interface {}
