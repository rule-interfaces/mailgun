public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dkim: Dkim.Interface, Sendable {
        public protocol Interface {
            var keys: MailgunContracts2.V1.Dkim.Keys { get }
        }
    }
}

extension MailgunContracts2.V1.Dkim: HTTP.Interface {}
