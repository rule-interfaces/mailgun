public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var x509: Mailgun.API.V2.X509 { get }
            var thresholds: Mailgun.API.V2.Thresholds { get }
            var ipWhitelist: Mailgun.API.V2.IpWhitelist { get }
            var bounceClassification: Mailgun.API.V2.BounceClassification { get }
        }
    }
}

extension Mailgun.API.V2: HTTP.Interface {}
