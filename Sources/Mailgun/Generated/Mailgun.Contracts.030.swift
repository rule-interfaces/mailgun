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

extension Mailgun.API.V3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            var domain: Mailgun.API.V3.Ips.Domain { get }
            var account: Mailgun.API.V3.Ips.Account { get }
            var domains: Mailgun.API.V3.Ips.Domains { get }
            var request: Mailgun.API.V3.Ips.Request { get }
            var details: Mailgun.API.V3.Ips.Details { get }
            var subaccounts: Mailgun.API.V3.Ips.Subaccounts { get }
            func list(_ query: Mailgun.API.V3.Ips.RequestValues.ListQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountListIpsDocResponse
            func get(ip: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountGetDocResponse
            func ipBand(addr: String, _ request: Mailgun.API.V3.Ips.RequestValues.IpBand) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Ips: HTTP.Interface {}

extension Mailgun.API.V3.Ips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips"
        HTTP.Query.form(Mailgun.API.V3.Ips.RequestValues.ListQuery.self)
    }
}

extension Mailgun.API.V3.Ips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips"
        \.ip
    }
}

extension Mailgun.API.V3.Ips.IpBand: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips"
        \.addr
        "ip_band"
        HTTP.Body.multipart(Mailgun.API.V3.Ips.RequestValues.IpBand.self)
    }
}

extension Mailgun.API.V3.Ips {
    public enum RequestValues {}
}

extension Mailgun.API.V3.Ips.RequestValues {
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

extension Mailgun.API.V3.Ips.RequestValues {
    public struct IpBand: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var ipBand: String

        public init(ipBand: String) {
            self.ipBand = ipBand
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(ipBand: values.ipBand)
        }

        public var values: Values { .init(ipBand: ipBand) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var ipBand: String

            public init(ipBand: String) {
                self.ipBand = ipBand
            }
        }
    }
}
