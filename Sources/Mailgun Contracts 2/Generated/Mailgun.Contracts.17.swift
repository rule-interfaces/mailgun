public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V4: V4.Interface, Sendable {
        public protocol Interface {
            var domains: MailgunContracts2.V4.Domains { get }
            var templates: MailgunContracts2.V4.Templates { get }
            var address: MailgunContracts2.V4.Address { get }
        }
    }
}

extension MailgunContracts2.V4: HTTP.Interface {}
