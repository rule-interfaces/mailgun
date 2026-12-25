public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V3.Address {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Platform: Platform.Interface, Sendable {
        public protocol Interface {
            var threshold: Mailgun.API.V3.Address.Platform.Threshold { get }
        }
    }
}

extension Mailgun.API.V3.Address.Platform: HTTP.Interface {}

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Address: Address.Interface, Sendable {
        public protocol Interface {
            var validate: Mailgun.API.V3.Address.Validate { get }
            var `private`: Mailgun.API.V3.Address.Private { get }
            var parse: Mailgun.API.V3.Address.Parse { get }
            var `public`: Mailgun.API.V3.Address.Public { get }
            var platform: Mailgun.API.V3.Address.Platform { get }
        }
    }
}

extension Mailgun.API.V3.Address: HTTP.Interface {}
