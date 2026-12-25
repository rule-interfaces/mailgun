public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1.Thresholds {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            var send: Mailgun.API.V1.Thresholds.Alerts.Send { get }
        }
    }
}

extension Mailgun.API.V1.Thresholds.Alerts: HTTP.Interface {}
