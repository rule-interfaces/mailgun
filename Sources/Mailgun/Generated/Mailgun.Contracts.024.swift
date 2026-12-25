public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V3.Ips {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var settings: Mailgun.API.V3.Ips.Account.Settings { get }
        }
    }
}

extension Mailgun.API.V3.Ips.Account: HTTP.Interface {}
