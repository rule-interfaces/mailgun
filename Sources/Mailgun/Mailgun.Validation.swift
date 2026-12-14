import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Validation: JSON.Coded, Hashable, Sendable {
        public var address: Email.Address
        public var result: Mailgun.Validation.Result
        public var risk: Mailgun.Validation.Risk
        public var isDisposableAddress: Bool
        public var isRoleAddress: Bool
        @Absent([])
        public var reason: [Mailgun.Validation.Reason]
        public var didYouMean: String?
        public var engagement: Mailgun.Validation.Engagement?
        public var rootAddress: String?

        public init(
            address: Email.Address,
            result: Mailgun.Validation.Result,
            risk: Mailgun.Validation.Risk,
            isDisposableAddress: Bool = false,
            isRoleAddress: Bool = false,
            reason: [Mailgun.Validation.Reason] = [],
            didYouMean: String? = nil,
            engagement: Mailgun.Validation.Engagement? = nil,
            rootAddress: String? = nil
        ) {
            self.address = address
            self.result = result
            self.risk = risk
            self.isDisposableAddress = isDisposableAddress
            self.isRoleAddress = isRoleAddress
            self.reason = reason
            self.didYouMean = didYouMean
            self.engagement = engagement
            self.rootAddress = rootAddress
        }
    }
}
