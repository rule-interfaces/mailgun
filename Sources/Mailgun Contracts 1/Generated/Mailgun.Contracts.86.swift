public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Address: Address.Interface, Sendable {
        public protocol Interface {
            var validate: MailgunContracts1.V3.Address.Validate { get }
            var `private`: MailgunContracts1.V3.Address.Private { get }
            var parse: MailgunContracts1.V3.Address.Parse { get }
            var `public`: MailgunContracts1.V3.Address.Public { get }
            var platform: MailgunContracts1.V3.Address.Platform { get }
        }
    }
}

extension MailgunContracts1.V3.Address: HTTP.Interface {}
