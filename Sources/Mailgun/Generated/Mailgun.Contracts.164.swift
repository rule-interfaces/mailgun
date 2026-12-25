public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V2 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Thresholds: Thresholds.Interface, Sendable {
        public protocol Interface {
            var limits: Mailgun.API.V2.Thresholds.Limits { get }
            var limitsPrimary: Mailgun.API.V2.Thresholds.LimitsPrimary { get }
        }
    }
}

extension Mailgun.API.V2.Thresholds: HTTP.Interface {}
