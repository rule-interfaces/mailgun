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
    public struct Whitelists: Whitelists.Interface, Sendable {
        public protocol Interface {
            var `import`: MailgunContracts1.V3.Whitelists.Import { get }
            func get(domainName: String, value: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookModelWhitelist
            func delete(domainName: String, value: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiDeleteWhitelistRecordResponse
            func get(
                domainName: String,
                _ query: MailgunContracts1.V3.Whitelists.Request.GetDomainNameQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiGetWhitelistPaginationResponse
            func create(
                domainName: String,
                _ request: MailgunContracts1.V3.Whitelists.Request.Create
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiInsertWhitelistRecordResponse
            func delete(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Whitelists: HTTP.Interface {}

extension MailgunContracts1.V3.Whitelists.GetDomainNameValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "v3/domains/{}/credentials",
            "v3/domains/{}/sending_queues",
            "v3/domains/{}/tracking",
            "v3/domains/{}/webhooks",
            "v3/ip_pools/{}/domains",
            "v3/ips/{}/domains",
            "v3/lists/{}/members",
            "v3/lists/{}/validate"
        )
        "v3"
        \.domainName
        "whitelists"
        \.value
    }
}

extension MailgunContracts1.V3.Whitelists.DeleteDomainNameValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}/credentials", "v3/domains/{}/dynamic_pools", "v3/ip_pools/{}/delegate", "v3/ips/{}/domains", "v3/lists/{}/validate")
        "v3"
        \.domainName
        "whitelists"
        \.value
    }
}

extension MailgunContracts1.V3.Whitelists.GetDomainNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/ips/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "whitelists"
        HTTP.Query.form(MailgunContracts1.V3.Whitelists.Request.GetDomainNameQuery.self)
    }
}

extension MailgunContracts1.V3.Whitelists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/ip_warmups/{}")
        "v3"
        \.domainName
        "whitelists"
        HTTP.Body.multipart(MailgunContracts1.V3.Whitelists.Request.Create.self)
    }
}

extension MailgunContracts1.V3.Whitelists.DeleteDomainName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}", "v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "whitelists"
    }
}

extension MailgunContracts1.V3.Whitelists {
    public enum Request {}
}

extension MailgunContracts1.V3.Whitelists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainNameQuery: Hashable, Sendable, Form.Coded {
        public var address: String
        public var term: String
        public var limit: Int64?
        public var page: String?

        public init(address: String, term: String, limit: Int64? = nil, page: String? = nil) {
            self.address = address
            self.term = term
            self.limit = limit
            self.page = page
        }
    }
}

extension MailgunContracts1.V3.Whitelists.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String
        public var domain: String?

        public init(address: String, domain: String? = nil) {
            self.address = address
            self.domain = domain
        }
    }
}

extension MailgunContracts1.V3.Whitelists.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(address: values.address, domain: values.domain)
    }

    public var values: Values { .init(address: address, domain: domain) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Whitelists.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var address: String
        public var domain: String?

        public init(address: String, domain: String? = nil) {
            self.address = address
            self.domain = domain
        }
    }
}
