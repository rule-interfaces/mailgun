import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelClientInfo: Hashable, Sendable, JSON.Coded {
        @Named("client-name")
        public var clientName: String?
        @Named("client-os")
        public var clientOs: String?
        @Named("client-type")
        public var clientType: String?
        @Named("device-type")
        public var deviceType: String?
        @Named("user-agent")
        public var userAgent: String?
        public var ip: String?
        public var bot: String?

        public init(clientName: String? = nil, clientOs: String? = nil, clientType: String? = nil, deviceType: String? = nil, userAgent: String? = nil, ip: String? = nil, bot: String? = nil) {
            self.clientName = clientName
            self.clientOs = clientOs
            self.clientType = clientType
            self.deviceType = deviceType
            self.userAgent = userAgent
            self.ip = ip
            self.bot = bot
        }
    }
}
