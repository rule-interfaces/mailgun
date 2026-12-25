public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V3.Ips {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            var new: Mailgun.API.V3.Ips.Request.New { get }
        }
    }
}

extension Mailgun.API.V3.Ips.Request: HTTP.Interface {}
