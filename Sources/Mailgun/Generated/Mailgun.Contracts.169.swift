public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v3: Mailgun.API.V3 { get }
            var v4: Mailgun.API.V4 { get }
            var v1: Mailgun.API.V1 { get }
            var v5: Mailgun.API.V5 { get }
            var v2: Mailgun.API.V2 { get }
        }
    }
}

extension Mailgun.API: HTTP.Interface {}
