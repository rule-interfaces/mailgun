public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Address {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Private: Private.Interface, Sendable {
        public protocol Interface {
            var validate: MailgunContracts1.V3.Address.Private.Validate { get }
            var parse: MailgunContracts1.V3.Address.Private.Parse { get }
        }
    }
}

extension MailgunContracts1.V3.Address.Private: HTTP.Interface {}
