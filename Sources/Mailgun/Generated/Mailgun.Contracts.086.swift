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

extension Mailgun.API.V4 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var verify: Mailgun.API.V4.Domains.Verify { get }
            var webhooks: Mailgun.API.V4.Domains.Webhooks { get }
            var keys: Mailgun.API.V4.Domains.Keys { get }
            func list(_ query: Mailgun.API.V4.Domains.Request.ListQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiListDomainResponse
            func create(_ request: Mailgun.API.V4.Domains.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainResp
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiFindDomainByNameResp
            func replace(name: String, _ request: Mailgun.API.V4.Domains.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainResp
        }
    }
}

extension Mailgun.API.V4.Domains: HTTP.Interface {}

extension Mailgun.API.V4.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/domains"
        HTTP.Query.form(Mailgun.API.V4.Domains.Request.ListQuery.self)
    }
}

extension Mailgun.API.V4.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/domains"
        HTTP.Body.multipart(Mailgun.API.V4.Domains.Request.Create.self)
    }
}

extension Mailgun.API.V4.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/domains"
        \.name
    }
}

extension Mailgun.API.V4.Domains.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/domains"
        \.name
        HTTP.Body.multipart(Mailgun.API.V4.Domains.Request.Replace.self)
    }
}

extension Mailgun.API.V4.Domains {
    public enum Request {}
}

extension Mailgun.API.V4.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var skip: Int64?
        public var state: String?
        public var sort: String?
        public var authority: String?
        public var search: String?
        public var includeSubaccounts: Bool?

        public init(limit: Int64? = nil, skip: Int64? = nil, state: String? = nil, sort: String? = nil, authority: String? = nil, search: String? = nil, includeSubaccounts: Bool? = nil) {
            self.limit = limit
            self.skip = skip
            self.state = state
            self.sort = sort
            self.authority = authority
            self.search = search
            self.includeSubaccounts = includeSubaccounts
        }
    }
}

extension Mailgun.API.V4.Domains.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var archiveTo: String?
        public var dkimHostName: String?
        public var dkimKeySize: String?
        public var dkimSelector: String?
        public var encryptIncomingMessage: Bool?
        public var forceDkimAuthority: Bool?
        public var forceRootDkimHost: Bool?
        public var wildcard: Bool?
        public var poolId: String?
        public var ips: String?
        public var requireTls: Bool?
        public var skipVerification: Bool?
        public var spamAction: String?
        public var smtpPassword: String?
        public var useAutomaticSenderSecurity: Bool?
        public var webhooksRedactPii: Bool?
        public var webPrefix: String?
        public var webScheme: String?
        public var messageTtl: Int64?

        public init(
            name: String,
            archiveTo: String? = nil,
            dkimHostName: String? = nil,
            dkimKeySize: String? = nil,
            dkimSelector: String? = nil,
            encryptIncomingMessage: Bool? = nil,
            forceDkimAuthority: Bool? = nil,
            forceRootDkimHost: Bool? = nil,
            wildcard: Bool? = nil,
            poolId: String? = nil,
            ips: String? = nil,
            requireTls: Bool? = nil,
            skipVerification: Bool? = nil,
            spamAction: String? = nil,
            smtpPassword: String? = nil,
            useAutomaticSenderSecurity: Bool? = nil,
            webhooksRedactPii: Bool? = nil,
            webPrefix: String? = nil,
            webScheme: String? = nil,
            messageTtl: Int64? = nil
        ) {
            self.name = name
            self.archiveTo = archiveTo
            self.dkimHostName = dkimHostName
            self.dkimKeySize = dkimKeySize
            self.dkimSelector = dkimSelector
            self.encryptIncomingMessage = encryptIncomingMessage
            self.forceDkimAuthority = forceDkimAuthority
            self.forceRootDkimHost = forceRootDkimHost
            self.wildcard = wildcard
            self.poolId = poolId
            self.ips = ips
            self.requireTls = requireTls
            self.skipVerification = skipVerification
            self.spamAction = spamAction
            self.smtpPassword = smtpPassword
            self.useAutomaticSenderSecurity = useAutomaticSenderSecurity
            self.webhooksRedactPii = webhooksRedactPii
            self.webPrefix = webPrefix
            self.webScheme = webScheme
            self.messageTtl = messageTtl
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(
                name: values.name,
                archiveTo: values.archiveTo,
                dkimHostName: values.dkimHostName,
                dkimKeySize: values.dkimKeySize,
                dkimSelector: values.dkimSelector,
                encryptIncomingMessage: values.encryptIncomingMessage,
                forceDkimAuthority: values.forceDkimAuthority,
                forceRootDkimHost: values.forceRootDkimHost,
                wildcard: values.wildcard,
                poolId: values.poolId,
                ips: values.ips,
                requireTls: values.requireTls,
                skipVerification: values.skipVerification,
                spamAction: values.spamAction,
                smtpPassword: values.smtpPassword,
                useAutomaticSenderSecurity: values.useAutomaticSenderSecurity,
                webhooksRedactPii: values.webhooksRedactPii,
                webPrefix: values.webPrefix,
                webScheme: values.webScheme,
                messageTtl: values.messageTtl
            )
        }

        public var values: Values {
            .init(
                name: name,
                archiveTo: archiveTo,
                dkimHostName: dkimHostName,
                dkimKeySize: dkimKeySize,
                dkimSelector: dkimSelector,
                encryptIncomingMessage: encryptIncomingMessage,
                forceDkimAuthority: forceDkimAuthority,
                forceRootDkimHost: forceRootDkimHost,
                wildcard: wildcard,
                poolId: poolId,
                ips: ips,
                requireTls: requireTls,
                skipVerification: skipVerification,
                spamAction: spamAction,
                smtpPassword: smtpPassword,
                useAutomaticSenderSecurity: useAutomaticSenderSecurity,
                webhooksRedactPii: webhooksRedactPii,
                webPrefix: webPrefix,
                webScheme: webScheme,
                messageTtl: messageTtl
            )
        }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var name: String
            public var archiveTo: String?
            public var dkimHostName: String?
            public var dkimKeySize: String?
            public var dkimSelector: String?
            public var encryptIncomingMessage: Bool?
            public var forceDkimAuthority: Bool?
            public var forceRootDkimHost: Bool?
            public var wildcard: Bool?
            public var poolId: String?
            public var ips: String?
            public var requireTls: Bool?
            public var skipVerification: Bool?
            public var spamAction: String?
            public var smtpPassword: String?
            public var useAutomaticSenderSecurity: Bool?
            public var webhooksRedactPii: Bool?
            public var webPrefix: String?
            public var webScheme: String?
            public var messageTtl: Int64?

            public init(
                name: String,
                archiveTo: String? = nil,
                dkimHostName: String? = nil,
                dkimKeySize: String? = nil,
                dkimSelector: String? = nil,
                encryptIncomingMessage: Bool? = nil,
                forceDkimAuthority: Bool? = nil,
                forceRootDkimHost: Bool? = nil,
                wildcard: Bool? = nil,
                poolId: String? = nil,
                ips: String? = nil,
                requireTls: Bool? = nil,
                skipVerification: Bool? = nil,
                spamAction: String? = nil,
                smtpPassword: String? = nil,
                useAutomaticSenderSecurity: Bool? = nil,
                webhooksRedactPii: Bool? = nil,
                webPrefix: String? = nil,
                webScheme: String? = nil,
                messageTtl: Int64? = nil
            ) {
                self.name = name
                self.archiveTo = archiveTo
                self.dkimHostName = dkimHostName
                self.dkimKeySize = dkimKeySize
                self.dkimSelector = dkimSelector
                self.encryptIncomingMessage = encryptIncomingMessage
                self.forceDkimAuthority = forceDkimAuthority
                self.forceRootDkimHost = forceRootDkimHost
                self.wildcard = wildcard
                self.poolId = poolId
                self.ips = ips
                self.requireTls = requireTls
                self.skipVerification = skipVerification
                self.spamAction = spamAction
                self.smtpPassword = smtpPassword
                self.useAutomaticSenderSecurity = useAutomaticSenderSecurity
                self.webhooksRedactPii = webhooksRedactPii
                self.webPrefix = webPrefix
                self.webScheme = webScheme
                self.messageTtl = messageTtl
            }
        }
    }
}

extension Mailgun.API.V4.Domains.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var archiveTo: String?
        public var mailfromHost: String?
        public var messageTtl: Int64?
        public var requireTls: Bool?
        public var skipVerification: Bool?
        public var smtpPassword: String?
        public var spamAction: String?
        public var useAutomaticSenderSecurity: Bool?
        public var webhooksRedactPii: Bool?
        public var webScheme: String?
        public var webPrefix: String?
        public var wildcard: Bool?

        public init(
            archiveTo: String? = nil,
            mailfromHost: String? = nil,
            messageTtl: Int64? = nil,
            requireTls: Bool? = nil,
            skipVerification: Bool? = nil,
            smtpPassword: String? = nil,
            spamAction: String? = nil,
            useAutomaticSenderSecurity: Bool? = nil,
            webhooksRedactPii: Bool? = nil,
            webScheme: String? = nil,
            webPrefix: String? = nil,
            wildcard: Bool? = nil
        ) {
            self.archiveTo = archiveTo
            self.mailfromHost = mailfromHost
            self.messageTtl = messageTtl
            self.requireTls = requireTls
            self.skipVerification = skipVerification
            self.smtpPassword = smtpPassword
            self.spamAction = spamAction
            self.useAutomaticSenderSecurity = useAutomaticSenderSecurity
            self.webhooksRedactPii = webhooksRedactPii
            self.webScheme = webScheme
            self.webPrefix = webPrefix
            self.wildcard = wildcard
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(
                archiveTo: values.archiveTo,
                mailfromHost: values.mailfromHost,
                messageTtl: values.messageTtl,
                requireTls: values.requireTls,
                skipVerification: values.skipVerification,
                smtpPassword: values.smtpPassword,
                spamAction: values.spamAction,
                useAutomaticSenderSecurity: values.useAutomaticSenderSecurity,
                webhooksRedactPii: values.webhooksRedactPii,
                webScheme: values.webScheme,
                webPrefix: values.webPrefix,
                wildcard: values.wildcard
            )
        }

        public var values: Values {
            .init(
                archiveTo: archiveTo,
                mailfromHost: mailfromHost,
                messageTtl: messageTtl,
                requireTls: requireTls,
                skipVerification: skipVerification,
                smtpPassword: smtpPassword,
                spamAction: spamAction,
                useAutomaticSenderSecurity: useAutomaticSenderSecurity,
                webhooksRedactPii: webhooksRedactPii,
                webScheme: webScheme,
                webPrefix: webPrefix,
                wildcard: wildcard
            )
        }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var archiveTo: String?
            public var mailfromHost: String?
            public var messageTtl: Int64?
            public var requireTls: Bool?
            public var skipVerification: Bool?
            public var smtpPassword: String?
            public var spamAction: String?
            public var useAutomaticSenderSecurity: Bool?
            public var webhooksRedactPii: Bool?
            public var webScheme: String?
            public var webPrefix: String?
            public var wildcard: Bool?

            public init(
                archiveTo: String? = nil,
                mailfromHost: String? = nil,
                messageTtl: Int64? = nil,
                requireTls: Bool? = nil,
                skipVerification: Bool? = nil,
                smtpPassword: String? = nil,
                spamAction: String? = nil,
                useAutomaticSenderSecurity: Bool? = nil,
                webhooksRedactPii: Bool? = nil,
                webScheme: String? = nil,
                webPrefix: String? = nil,
                wildcard: Bool? = nil
            ) {
                self.archiveTo = archiveTo
                self.mailfromHost = mailfromHost
                self.messageTtl = messageTtl
                self.requireTls = requireTls
                self.skipVerification = skipVerification
                self.smtpPassword = smtpPassword
                self.spamAction = spamAction
                self.useAutomaticSenderSecurity = useAutomaticSenderSecurity
                self.webhooksRedactPii = webhooksRedactPii
                self.webScheme = webScheme
                self.webPrefix = webPrefix
                self.wildcard = wildcard
            }
        }
    }
}
