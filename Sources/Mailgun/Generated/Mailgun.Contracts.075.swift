public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V3.Address {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Private: Private.Interface, Sendable {
        public protocol Interface {
            var validate: Mailgun.API.V3.Address.Private.Validate { get }
            var parse: Mailgun.API.V3.Address.Private.Parse { get }
        }
    }
}

extension Mailgun.API.V3.Address.Private: HTTP.Interface {}
