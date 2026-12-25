public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var metrics: Mailgun.API.V1.Analytics.Metrics { get }
            var usage: Mailgun.API.V1.Analytics.Usage { get }
            var logs: Mailgun.API.V1.Analytics.Logs { get }
            var tags: Mailgun.API.V1.Analytics.Tags { get }
        }
    }
}

extension Mailgun.API.V1.Analytics: HTTP.Interface {}
