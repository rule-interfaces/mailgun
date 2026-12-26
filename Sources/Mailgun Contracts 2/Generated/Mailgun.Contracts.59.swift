public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var dkim: MailgunContracts2.V1.Dkim { get }
            var webhooks: MailgunContracts2.V1.Webhooks { get }
            var dkimManagement: MailgunContracts2.V1.DkimManagement { get }
            var dynamicPools: MailgunContracts2.V1.DynamicPools { get }
            var analytics: MailgunContracts2.V1.Analytics { get }
            var thresholds: MailgunContracts2.V1.Thresholds { get }
            var alerts: MailgunContracts2.V1.Alerts { get }
            var keys: MailgunContracts2.V1.Keys { get }
        }
    }
}

extension MailgunContracts2.V1: HTTP.Interface {}
