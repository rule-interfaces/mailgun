public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var metrics: MailgunContracts2.V1.Analytics.Metrics { get }
            var usage: MailgunContracts2.V1.Analytics.Usage { get }
            var logs: MailgunContracts2.V1.Analytics.Logs { get }
            var tags: MailgunContracts2.V1.Analytics.Tags { get }
        }
    }
}

extension MailgunContracts2.V1.Analytics: HTTP.Interface {}
