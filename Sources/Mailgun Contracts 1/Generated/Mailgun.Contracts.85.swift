public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Address {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Platform: Platform.Interface, Sendable {
        public protocol Interface {
            var threshold: MailgunContracts1.V3.Address.Platform.Threshold { get }
        }
    }
}

extension MailgunContracts1.V3.Address.Platform: HTTP.Interface {}
