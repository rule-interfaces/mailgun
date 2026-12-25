public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V2 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BounceClassification: BounceClassification.Interface, Sendable {
        public protocol Interface {
            var metrics: Mailgun.API.V2.BounceClassification.Metrics { get }
        }
    }
}

extension Mailgun.API.V2.BounceClassification: HTTP.Interface {}
