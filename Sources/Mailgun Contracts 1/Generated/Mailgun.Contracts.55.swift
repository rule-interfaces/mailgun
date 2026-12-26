public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregates: Aggregates.Interface, Sendable {
        public protocol Interface {
            var providers: MailgunContracts1.V3.Aggregates.Providers { get }
            var devices: MailgunContracts1.V3.Aggregates.Devices { get }
            var countries: MailgunContracts1.V3.Aggregates.Countries { get }
        }
    }
}

extension MailgunContracts1.V3.Aggregates: HTTP.Interface {}
