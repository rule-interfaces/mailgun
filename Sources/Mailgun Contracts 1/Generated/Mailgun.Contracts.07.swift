public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DkimAuthority: DkimAuthority.Interface, Sendable {
        public protocol Interface {
            func replace(
                name: String,
                _ request: MailgunContracts1.V3.Domains.DkimAuthority.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiReassignDkimAuthorityResp
        }
    }
}

extension MailgunContracts1.V3.Domains.DkimAuthority: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.DkimAuthority.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/domains"
        \.name
        "dkim_authority"
        HTTP.Body.multipart(MailgunContracts1.V3.Domains.DkimAuthority.Request.Replace.self)
    }
}

extension MailgunContracts1.V3.Domains.DkimAuthority {
    public enum Request {}
}

extension MailgunContracts1.V3.Domains.DkimAuthority.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var `self`: Bool?

        public init(self _self: Bool? = nil) {
            self.`self` = _self
        }
    }
}

extension MailgunContracts1.V3.Domains.DkimAuthority.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(self: values.`self`)
    }

    public var values: Values { .init(self: self.`self`) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Domains.DkimAuthority.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var `self`: Bool?

        public init(self _self: Bool? = nil) {
            self.`self` = _self
        }
    }
}
