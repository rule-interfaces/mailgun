public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Address: Address.Interface, Sendable {
        public protocol Interface {
            var validate: MailgunContracts2.V4.Address.Validate { get }
        }
    }
}

extension MailgunContracts2.V4.Address: HTTP.Interface {}
