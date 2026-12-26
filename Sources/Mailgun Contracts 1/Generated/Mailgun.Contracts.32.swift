public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            var all: MailgunContracts1.V3.Ips.Details.All { get }
        }
    }
}

extension MailgunContracts1.V3.Ips.Details: HTTP.Interface {}
