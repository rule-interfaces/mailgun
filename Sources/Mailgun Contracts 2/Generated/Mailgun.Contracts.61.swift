public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V5.Accounts.Subaccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpPools: IpPools.Interface, Sendable {
        public protocol Interface {
            var all: MailgunContracts2.V5.Accounts.Subaccounts.IpPools.All { get }
        }
    }
}

extension MailgunContracts2.V5.Accounts.Subaccounts.IpPools: HTTP.Interface {}
