public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V4 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Address: Address.Interface, Sendable {
        public protocol Interface {
            var validate: Mailgun.API.V4.Address.Validate { get }
        }
    }
}

extension Mailgun.API.V4.Address: HTTP.Interface {}

extension Mailgun.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V4: V4.Interface, Sendable {
        public protocol Interface {
            var domains: Mailgun.API.V4.Domains { get }
            var templates: Mailgun.API.V4.Templates { get }
            var address: Mailgun.API.V4.Address { get }
        }
    }
}

extension Mailgun.API.V4: HTTP.Interface {}
