public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var metrics: MailgunContracts2.V1.Analytics.Usage.Metrics { get }
        }
    }
}

extension MailgunContracts2.V1.Analytics.Usage: HTTP.Interface {}
