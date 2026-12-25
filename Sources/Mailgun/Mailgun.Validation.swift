import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    @Memberwise
    @frozen public struct Validation: JSON.Coded, Hashable, Sendable {
        public var address: Email.Address
        public var result: Mailgun.Validation.Result
        public var risk: Mailgun.Validation.Risk
        public var isDisposableAddress: Bool = false
        public var isRoleAddress: Bool = false
        @Absent([])
        public var reason: [Mailgun.Validation.Reason] = []
        public var didYouMean: String?
        public var engagement: Mailgun.Validation.Engagement?
        public var rootAddress: String?
    }
}
