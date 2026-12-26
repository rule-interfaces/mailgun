public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tag: Tag.Interface, Sendable {
        public protocol Interface {
            var devices: MailgunContracts1.V3.Domains.Tag.Devices { get }
            var providers: MailgunContracts1.V3.Domains.Tag.Providers { get }
            var countries: MailgunContracts1.V3.Domains.Tag.Countries { get }
        }
    }
}

extension MailgunContracts1.V3.Domains.Tag: HTTP.Interface {}
