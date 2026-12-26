public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            var domain: MailgunContracts1.V3.Ips.Domain { get }
            var account: MailgunContracts1.V3.Ips.Account { get }
            var domains: MailgunContracts1.V3.Ips.Domains { get }
            var request: MailgunContracts1.V3.Ips.Request { get }
            var details: MailgunContracts1.V3.Ips.Details { get }
            var subaccounts: MailgunContracts1.V3.Ips.Subaccounts { get }
            func list(_ query: MailgunContracts1.V3.Ips.RequestValues.ListQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountListIpsDocResponse
            func get(ip: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountGetDocResponse
            func ipBand(addr: String, _ request: MailgunContracts1.V3.Ips.RequestValues.IpBand) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Ips: HTTP.Interface {}

extension MailgunContracts1.V3.Ips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips"
        HTTP.Query.form(MailgunContracts1.V3.Ips.RequestValues.ListQuery.self)
    }
}

extension MailgunContracts1.V3.Ips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips"
        \.ip
    }
}

extension MailgunContracts1.V3.Ips.IpBand: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips"
        \.addr
        "ip_band"
        HTTP.Body.multipart(MailgunContracts1.V3.Ips.RequestValues.IpBand.self)
    }
}

extension MailgunContracts1.V3.Ips {
    public enum RequestValues {}
}

extension MailgunContracts1.V3.Ips.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var dedicated: Bool?
        public var enabled: Bool?

        public init(dedicated: Bool? = nil, enabled: Bool? = nil) {
            self.dedicated = dedicated
            self.enabled = enabled
        }
    }
}

extension MailgunContracts1.V3.Ips.RequestValues {
    public struct IpBand: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var ipBand: String

        public init(ipBand: String) {
            self.ipBand = ipBand
        }
    }
}

extension MailgunContracts1.V3.Ips.RequestValues.IpBand {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(ipBand: values.ipBand)
    }

    public var values: Values { .init(ipBand: ipBand) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Ips.RequestValues.IpBand {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var ipBand: String

        public init(ipBand: String) {
            self.ipBand = ipBand
        }
    }
}
