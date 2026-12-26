public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var x509: MailgunContracts2.V2.X509 { get }
            var thresholds: MailgunContracts2.V2.Thresholds { get }
            var ipWhitelist: MailgunContracts2.V2.IpWhitelist { get }
            var bounceClassification: MailgunContracts2.V2.BounceClassification { get }
        }
    }
}

extension MailgunContracts2.V2: HTTP.Interface {}
