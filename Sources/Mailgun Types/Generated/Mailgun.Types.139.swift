import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStatusObject: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        @Named("attempt-no")
        public var attemptNo: Int64?
        public var message: String?
        public var description: String?
        @Named("enhanced-code")
        public var enhancedCode: String?
        public var mxhost: String?
        @Named("certificate-verified")
        public var certificateVerified: Bool?
        public var tls: Bool?
        public var utf8: Bool?
        @Named("first-delivery-attempt-seconds")
        public var firstDeliveryAttemptSeconds: Double?
        @Named("session-seconds")
        public var sessionSeconds: Double?
        @Named("retry-seconds")
        public var retrySeconds: Int64?

        public init(
            code: Int64? = nil,
            attemptNo: Int64? = nil,
            message: String? = nil,
            description: String? = nil,
            enhancedCode: String? = nil,
            mxhost: String? = nil,
            certificateVerified: Bool? = nil,
            tls: Bool? = nil,
            utf8: Bool? = nil,
            firstDeliveryAttemptSeconds: Double? = nil,
            sessionSeconds: Double? = nil,
            retrySeconds: Int64? = nil
        ) {
            self.code = code
            self.attemptNo = attemptNo
            self.message = message
            self.description = description
            self.enhancedCode = enhancedCode
            self.mxhost = mxhost
            self.certificateVerified = certificateVerified
            self.tls = tls
            self.utf8 = utf8
            self.firstDeliveryAttemptSeconds = firstDeliveryAttemptSeconds
            self.sessionSeconds = sessionSeconds
            self.retrySeconds = retrySeconds
        }
    }
}
