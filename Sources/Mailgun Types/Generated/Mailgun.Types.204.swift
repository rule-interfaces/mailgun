import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelEnvelope: Hashable, Sendable, JSON.Coded {
        public var sender: String?
        public var transport: String?
        @Named("sending-ip")
        public var sendingIp: String?
        public var targets: String?
        @Named("i-ip-pool-id")
        public var iIpPoolId: String?

        public init(sender: String? = nil, transport: String? = nil, sendingIp: String? = nil, targets: String? = nil, iIpPoolId: String? = nil) {
            self.sender = sender
            self.transport = transport
            self.sendingIp = sendingIp
            self.targets = targets
            self.iIpPoolId = iIpPoolId
        }
    }
}
