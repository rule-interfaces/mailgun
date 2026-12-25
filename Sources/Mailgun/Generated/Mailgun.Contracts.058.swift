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
    public struct Whitelists: Whitelists.Interface, Sendable {
        public protocol Interface {
            var `import`: Mailgun.API.V3.Whitelists.Import { get }
            func get(domainName: String, value: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookModelWhitelist
            func delete(domainName: String, value: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiDeleteWhitelistRecordResponse
            func get(
                domainName: String,
                _ query: Mailgun.API.V3.Whitelists.Request.GetDomainNameQueryQuery
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiGetWhitelistPaginationResponse
            func create(domainName: String, _ request: Mailgun.API.V3.Whitelists.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiInsertWhitelistRecordResponse
            func delete(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Whitelists: HTTP.Interface {}

extension Mailgun.API.V3.Whitelists.GetDomainNameValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "whitelists"
        \.value
    }
}

extension Mailgun.API.V3.Whitelists.DeleteDomainNameValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "whitelists"
        \.value
    }
}

extension Mailgun.API.V3.Whitelists.GetDomainNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.domainName
        "whitelists"
        HTTP.Query.form(Mailgun.API.V3.Whitelists.Request.GetDomainNameQueryQuery.self)
    }
}

extension Mailgun.API.V3.Whitelists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.domainName
        "whitelists"
        HTTP.Body.multipart(Mailgun.API.V3.Whitelists.Request.Create.self)
    }
}

extension Mailgun.API.V3.Whitelists.DeleteDomainName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.domainName
        "whitelists"
    }
}

extension Mailgun.API.V3.Whitelists {
    public enum Request {}
}

extension Mailgun.API.V3.Whitelists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainNameQueryQuery: Hashable, Sendable, Form.Coded {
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

extension Mailgun.API.V3.Whitelists.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var address: String
        public var domain: String?

        public init(address: String, domain: String? = nil) {
            self.address = address
            self.domain = domain
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(address: values.address, domain: values.domain)
        }

        public var values: Values { .init(address: address, domain: domain) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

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
}
