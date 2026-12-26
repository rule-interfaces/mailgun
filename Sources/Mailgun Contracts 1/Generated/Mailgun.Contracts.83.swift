public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Address {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var threshold: MailgunContracts1.V3.Address.Public.Threshold { get }
        }
    }
}

extension MailgunContracts1.V3.Address.Public: HTTP.Interface {}
