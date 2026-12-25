public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DkimManagement: DkimManagement.Interface, Sendable {
        public protocol Interface {
            var domains: Mailgun.API.V1.DkimManagement.Domains { get }
        }
    }
}

extension Mailgun.API.V1.DkimManagement: HTTP.Interface {}
