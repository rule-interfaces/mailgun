import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Address.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: MailgunContracts2.V4.Address.Validate.Jobs.Request.GetHeaders) async throws(Mailgun.Failure) -> Mailgun.GetResponse
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Jobs: HTTP.Interface {}

extension MailgunContracts2.V4.Address.Validate.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate/jobs"
        HTTP.Header.record(MailgunContracts2.V4.Address.Validate.Jobs.Request.GetHeaders.self)
    }
}

extension MailgunContracts2.V4.Address.Validate.Jobs {
    public enum Request {}
}

extension MailgunContracts2.V4.Address.Validate.Jobs.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}

extension MailgunContracts2.V4.Address.Validate.Jobs.Request.GetHeaders {
    public static var names: [String] { ["X-Mailgun-Account-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMailgunAccountId: values.xMailgunAccountId)
    }

    public var values: Values { .init(xMailgunAccountId: xMailgunAccountId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MailgunContracts2.V4.Address.Validate.Jobs.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Mailgun-Account-Id")
        public var xMailgunAccountId: String

        public init(xMailgunAccountId: String) {
            self.xMailgunAccountId = xMailgunAccountId
        }
    }
}
