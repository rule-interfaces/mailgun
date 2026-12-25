import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelDeliveryStatus: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("attempt-no")
        public var attemptNo: Int64?
        public var code: Int64?
        @Named("bounce-type")
        public var bounceType: String?
        public var description: String?
        @Named("session-seconds")
        public var sessionSeconds: Double?
        @Named("retry-seconds")
        public var retrySeconds: Int64?
        @Named("enhanced-code")
        public var enhancedCode: String?
        @Named("mx-host")
        public var mxHost: String?
        @Named("certificate-verified")
        public var certificateVerified: Bool?
        public var tls: Bool?
        public var utf8: Bool?
        @Named("first-delivery-attempt-seconds")
        public var firstDeliveryAttemptSeconds: Double?
        @Named("last-code")
        public var lastCode: Int64?
        @Named("last-message")
        public var lastMessage: String?

        public init(
            message: String? = nil,
            attemptNo: Int64? = nil,
            code: Int64? = nil,
            bounceType: String? = nil,
            description: String? = nil,
            sessionSeconds: Double? = nil,
            retrySeconds: Int64? = nil,
            enhancedCode: String? = nil,
            mxHost: String? = nil,
            certificateVerified: Bool? = nil,
            tls: Bool? = nil,
            utf8: Bool? = nil,
            firstDeliveryAttemptSeconds: Double? = nil,
            lastCode: Int64? = nil,
            lastMessage: String? = nil
        ) {
            self.message = message
            self.attemptNo = attemptNo
            self.code = code
            self.bounceType = bounceType
            self.description = description
            self.sessionSeconds = sessionSeconds
            self.retrySeconds = retrySeconds
            self.enhancedCode = enhancedCode
            self.mxHost = mxHost
            self.certificateVerified = certificateVerified
            self.tls = tls
            self.utf8 = utf8
            self.firstDeliveryAttemptSeconds = firstDeliveryAttemptSeconds
            self.lastCode = lastCode
            self.lastMessage = lastMessage
        }
    }
}
