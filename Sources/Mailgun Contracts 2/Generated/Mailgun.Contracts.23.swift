public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DkimManagement: DkimManagement.Interface, Sendable {
        public protocol Interface {
            var domains: MailgunContracts2.V1.DkimManagement.Domains { get }
        }
    }
}

extension MailgunContracts2.V1.DkimManagement: HTTP.Interface {}
