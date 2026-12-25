public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var dkim: Mailgun.API.V1.Dkim { get }
            var webhooks: Mailgun.API.V1.Webhooks { get }
            var dkimManagement: Mailgun.API.V1.DkimManagement { get }
            var dynamicPools: Mailgun.API.V1.DynamicPools { get }
            var analytics: Mailgun.API.V1.Analytics { get }
            var thresholds: Mailgun.API.V1.Thresholds { get }
            var alerts: Mailgun.API.V1.Alerts { get }
            var keys: Mailgun.API.V1.Keys { get }
        }
    }
}

extension Mailgun.API.V1: HTTP.Interface {}
