public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregates: Aggregates.Interface, Sendable {
        public protocol Interface {
            var providers: Mailgun.API.V3.Aggregates.Providers { get }
            var devices: Mailgun.API.V3.Aggregates.Devices { get }
            var countries: Mailgun.API.V3.Aggregates.Countries { get }
        }
    }
}

extension Mailgun.API.V3.Aggregates: HTTP.Interface {}
