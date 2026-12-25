public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1.Analytics {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var metrics: Mailgun.API.V1.Analytics.Usage.Metrics { get }
        }
    }
}

extension Mailgun.API.V1.Analytics.Usage: HTTP.Interface {}
