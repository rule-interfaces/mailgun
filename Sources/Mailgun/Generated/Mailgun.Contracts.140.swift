public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V5.Accounts.Subaccounts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpPools: IpPools.Interface, Sendable {
        public protocol Interface {
            var all: Mailgun.API.V5.Accounts.Subaccounts.IpPools.All { get }
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.IpPools: HTTP.Interface {}
