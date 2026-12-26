public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            var tag: MailgunContracts1.V3.Domains.Limits.Tag { get }
        }
    }
}

extension MailgunContracts1.V3.Domains.Limits: HTTP.Interface {}
