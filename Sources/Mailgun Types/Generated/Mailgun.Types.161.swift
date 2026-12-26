import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelLogEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var event: String
        @Named("@timestamp")
        public var timestamp: String
        public var account: Mailgun.GithubComMailgunLogsApiPkgApiModelAccount?
        public var campaigns: [Mailgun.GithubComMailgunLogsApiPkgApiModelCampaign]?
        public var tags: [String]?
        public var method: String?
        @Named("originating-ip")
        public var originatingIp: String?
        @Named("api-key-id")
        public var apiKeyId: String?
        @Named("delivered-at")
        public var deliveredAt: String?
        @Named("delivery-status")
        public var deliveryStatus: Mailgun.GithubComMailgunLogsApiPkgApiModelDeliveryStatus?
        @Named("i-delivery-optimizer")
        public var iDeliveryOptimizer: String?
        public var domain: Mailgun.GithubComMailgunLogsApiPkgApiModelDomain?
        public var recipient: String?
        @Named("recipient-domain")
        public var recipientDomain: String?
        @Named("recipient-provider")
        public var recipientProvider: String?
        public var envelope: Mailgun.GithubComMailgunLogsApiPkgApiModelEnvelope?
        public var storage: Mailgun.GithubComMailgunLogsApiPkgApiModelStorage?
        public var template: Mailgun.GithubComMailgunLogsApiPkgApiModelTemplate?
        @Named("log-level")
        public var logLevel: String?
        @Named("user-variables")
        public var userVariables: String?
        public var message: Mailgun.GithubComMailgunLogsApiPkgApiModelMessage?
        public var flags: Mailgun.GithubComMailgunLogsApiPkgApiModelFlags?
        @Named("primary-dkim")
        public var primaryDkim: String?
        public var ip: String?
        public var geolocation: Mailgun.GithubComMailgunLogsApiPkgApiModelGeoLocation?
        @Named("client-info")
        public var clientInfo: Mailgun.GithubComMailgunLogsApiPkgApiModelClientInfo?
        public var severity: String?
        public var reason: String?
        public var routes: Mailgun.GithubComMailgunLogsApiPkgApiModelRoutes?
        @Named("mailing-list")
        public var mailingList: Mailgun.GithubComMailgunLogsApiPkgApiModelMailingList?
        public var url: String?

        public init(
            id: String,
            event: String,
            timestamp: String,
            account: Mailgun.GithubComMailgunLogsApiPkgApiModelAccount? = nil,
            campaigns: [Mailgun.GithubComMailgunLogsApiPkgApiModelCampaign]? = nil,
            tags: [String]? = nil,
            method: String? = nil,
            originatingIp: String? = nil,
            apiKeyId: String? = nil,
            deliveredAt: String? = nil,
            deliveryStatus: Mailgun.GithubComMailgunLogsApiPkgApiModelDeliveryStatus? = nil,
            iDeliveryOptimizer: String? = nil,
            domain: Mailgun.GithubComMailgunLogsApiPkgApiModelDomain? = nil,
            recipient: String? = nil,
            recipientDomain: String? = nil,
            recipientProvider: String? = nil,
            envelope: Mailgun.GithubComMailgunLogsApiPkgApiModelEnvelope? = nil,
            storage: Mailgun.GithubComMailgunLogsApiPkgApiModelStorage? = nil,
            template: Mailgun.GithubComMailgunLogsApiPkgApiModelTemplate? = nil,
            logLevel: String? = nil,
            userVariables: String? = nil,
            message: Mailgun.GithubComMailgunLogsApiPkgApiModelMessage? = nil,
            flags: Mailgun.GithubComMailgunLogsApiPkgApiModelFlags? = nil,
            primaryDkim: String? = nil,
            ip: String? = nil,
            geolocation: Mailgun.GithubComMailgunLogsApiPkgApiModelGeoLocation? = nil,
            clientInfo: Mailgun.GithubComMailgunLogsApiPkgApiModelClientInfo? = nil,
            severity: String? = nil,
            reason: String? = nil,
            routes: Mailgun.GithubComMailgunLogsApiPkgApiModelRoutes? = nil,
            mailingList: Mailgun.GithubComMailgunLogsApiPkgApiModelMailingList? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.event = event
            self.timestamp = timestamp
            self.account = account
            self.campaigns = campaigns
            self.tags = tags
            self.method = method
            self.originatingIp = originatingIp
            self.apiKeyId = apiKeyId
            self.deliveredAt = deliveredAt
            self.deliveryStatus = deliveryStatus
            self.iDeliveryOptimizer = iDeliveryOptimizer
            self.domain = domain
            self.recipient = recipient
            self.recipientDomain = recipientDomain
            self.recipientProvider = recipientProvider
            self.envelope = envelope
            self.storage = storage
            self.template = template
            self.logLevel = logLevel
            self.userVariables = userVariables
            self.message = message
            self.flags = flags
            self.primaryDkim = primaryDkim
            self.ip = ip
            self.geolocation = geolocation
            self.clientInfo = clientInfo
            self.severity = severity
            self.reason = reason
            self.routes = routes
            self.mailingList = mailingList
            self.url = url
        }
    }
}
