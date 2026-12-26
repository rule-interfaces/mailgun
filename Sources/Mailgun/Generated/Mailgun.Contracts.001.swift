public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Mailgun_Contracts_1
public import Mailgun_Contracts_2

extension MailgunContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v3: MailgunContracts1.V3 { get }
            var v4: MailgunContracts2.V4 { get }
            var v1: MailgunContracts2.V1 { get }
            var v5: MailgunContracts2.V5 { get }
            var v2: MailgunContracts2.V2 { get }
        }
    }
}

extension MailgunContracts.API: HTTP.Interface {}

extension MailgunContracts.API {
    public typealias V3 = MailgunContracts1.V3
}

extension MailgunContracts.API {
    public typealias V4 = MailgunContracts2.V4
}

extension MailgunContracts.API {
    public typealias V1 = MailgunContracts2.V1
}

extension MailgunContracts.API {
    public typealias V5 = MailgunContracts2.V5
}

extension MailgunContracts.API {
    public typealias V2 = MailgunContracts2.V2
}
