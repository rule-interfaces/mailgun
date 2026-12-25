public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V3.Domains.All {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicPools: DynamicPools.Interface, Sendable {
        public protocol Interface {
            var enroll: Mailgun.API.V3.Domains.All.DynamicPools.Enroll { get }
        }
    }
}

extension Mailgun.API.V3.Domains.All.DynamicPools: HTTP.Interface {}

extension Mailgun.API.V3.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var dynamicPools: Mailgun.API.V3.Domains.All.DynamicPools { get }
        }
    }
}

extension Mailgun.API.V3.Domains.All: HTTP.Interface {}
