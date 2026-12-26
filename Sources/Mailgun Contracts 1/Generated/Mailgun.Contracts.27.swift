public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var settings: MailgunContracts1.V3.Ips.Account.Settings { get }
        }
    }
}

extension MailgunContracts1.V3.Ips.Account: HTTP.Interface {}
