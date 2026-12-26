public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunValidationsValidationV3Response: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var didYouMean: JSON
        public var isDisposableAddress: Bool
        public var isRoleAddress: Bool
        public var isValid: Bool
        public var mailboxVerification: String
        public var reason: JSON
        public var parts: Mailgun.GithubComMailgunValidationsValidationAddressParts?

        public init(
            address: String,
            didYouMean: JSON,
            isDisposableAddress: Bool,
            isRoleAddress: Bool,
            isValid: Bool,
            mailboxVerification: String,
            reason: JSON,
            parts: Mailgun.GithubComMailgunValidationsValidationAddressParts? = nil
        ) {
            self.address = address
            self.didYouMean = didYouMean
            self.isDisposableAddress = isDisposableAddress
            self.isRoleAddress = isRoleAddress
            self.isValid = isValid
            self.mailboxVerification = mailboxVerification
            self.reason = reason
            self.parts = parts
        }
    }
}
