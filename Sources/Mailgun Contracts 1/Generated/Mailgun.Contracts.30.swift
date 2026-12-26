public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            var new: MailgunContracts1.V3.Ips.Request.New { get }
        }
    }
}

extension MailgunContracts1.V3.Ips.Request: HTTP.Interface {}
