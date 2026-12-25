public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicPools: DynamicPools.Interface, Sendable {
        public protocol Interface {
            var domains: Mailgun.API.V1.DynamicPools.Domains { get }
            var history: Mailgun.API.V1.DynamicPools.History { get }
        }
    }
}

extension Mailgun.API.V1.DynamicPools: HTTP.Interface {}
