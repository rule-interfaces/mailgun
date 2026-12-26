import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelFlags: Hashable, Sendable, JSON.Coded {
        @Named("is-authenticated")
        public var isAuthenticated: Bool
        @Named("is-system-test")
        public var isSystemTest: Bool
        @Named("is-routed")
        public var isRouted: Bool
        @Named("is-test-mode")
        public var isTestMode: Bool
        @Named("is-delayed-bounce")
        public var isDelayedBounce: Bool
        @Named("is-callback")
        public var isCallback: Bool
        @Named("is-webhook")
        public var isWebhook: Bool
        @Named("is-amp")
        public var isAmp: Bool?
        @Named("is-encrypted")
        public var isEncrypted: Bool?

        public init(
            isAuthenticated: Bool,
            isSystemTest: Bool,
            isRouted: Bool,
            isTestMode: Bool,
            isDelayedBounce: Bool,
            isCallback: Bool,
            isWebhook: Bool,
            isAmp: Bool? = nil,
            isEncrypted: Bool? = nil
        ) {
            self.isAuthenticated = isAuthenticated
            self.isSystemTest = isSystemTest
            self.isRouted = isRouted
            self.isTestMode = isTestMode
            self.isDelayedBounce = isDelayedBounce
            self.isCallback = isCallback
            self.isWebhook = isWebhook
            self.isAmp = isAmp
            self.isEncrypted = isEncrypted
        }
    }
}
