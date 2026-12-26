public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BounceClassification: BounceClassification.Interface, Sendable {
        public protocol Interface {
            var metrics: MailgunContracts2.V2.BounceClassification.Metrics { get }
        }
    }
}

extension MailgunContracts2.V2.BounceClassification: HTTP.Interface {}
