import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeObject: Hashable, Sendable, JSON.Coded {
        public var sender: String?
        public var targets: String?
        public var transport: String?
        @Named("sending-ip")
        public var sendingIp: String?

        public init(sender: String? = nil, targets: String? = nil, transport: String? = nil, sendingIp: String? = nil) {
            self.sender = sender
            self.targets = targets
            self.transport = transport
            self.sendingIp = sendingIp
        }
    }
}
