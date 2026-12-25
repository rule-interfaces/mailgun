public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Thresholds: Thresholds.Interface, Sendable {
        public protocol Interface {
            var alerts: Mailgun.API.V1.Thresholds.Alerts { get }
            var limits: Mailgun.API.V1.Thresholds.Limits { get }
            var hits: Mailgun.API.V1.Thresholds.Hits { get }
        }
    }
}

extension Mailgun.API.V1.Thresholds: HTTP.Interface {}
