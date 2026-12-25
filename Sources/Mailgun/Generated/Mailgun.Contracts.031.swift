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

extension Mailgun.API.V3.DynamicPools {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mailgun.API.V3.DynamicPools.All.Request.Create) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.DynamicPools.All: HTTP.Interface {}

extension Mailgun.API.V3.DynamicPools.All.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/dynamic_pools/all"
        HTTP.Body.multipart(Mailgun.API.V3.DynamicPools.All.Request.Create.self)
    }
}

extension Mailgun.API.V3.DynamicPools.All.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/dynamic_pools/all"
    }
}

extension Mailgun.API.V3.DynamicPools.All {
    public enum Request {}
}

extension Mailgun.API.V3.DynamicPools.All.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var goodReputation: String
        public var poorReputation: String
        public var newSenders: String

        public init(goodReputation: String, poorReputation: String, newSenders: String) {
            self.goodReputation = goodReputation
            self.poorReputation = poorReputation
            self.newSenders = newSenders
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(goodReputation: values.goodReputation, poorReputation: values.poorReputation, newSenders: values.newSenders)
        }

        public var values: Values { .init(goodReputation: goodReputation, poorReputation: poorReputation, newSenders: newSenders) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var goodReputation: String
            public var poorReputation: String
            public var newSenders: String

            public init(goodReputation: String, poorReputation: String, newSenders: String) {
                self.goodReputation = goodReputation
                self.poorReputation = poorReputation
                self.newSenders = newSenders
            }
        }
    }
}
