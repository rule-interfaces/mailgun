public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Unsubscribes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(domainName: String, _ request: MailgunContracts1.V3.Unsubscribes.Import.Request.Create) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Unsubscribes.Import: HTTP.Interface {}

extension MailgunContracts1.V3.Unsubscribes.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/dynamic_pools/{}/{}")
        "v3"
        \.domainName
        "unsubscribes/import"
        HTTP.Body.multipart(MailgunContracts1.V3.Unsubscribes.Import.Request.Create.self)
    }
}

extension MailgunContracts1.V3.Unsubscribes.Import {
    public enum Request {}
}

extension MailgunContracts1.V3.Unsubscribes.Import.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: String

        public init(file: String) {
            self.file = file
        }
    }
}

extension MailgunContracts1.V3.Unsubscribes.Import.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: values.file)
    }

    public var values: Values { .init(file: file) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension MailgunContracts1.V3.Unsubscribes.Import.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var file: String

        public init(file: String) {
            self.file = file
        }
    }
}
