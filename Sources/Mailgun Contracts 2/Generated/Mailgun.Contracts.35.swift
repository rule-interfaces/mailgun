public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            var limits: MailgunContracts2.V1.Analytics.Tags.Limits { get }
            func create(_ request: MailgunContracts2.V1.Analytics.Tags.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTagsApiPkgApiModelTagsResponse
            func replace(_ request: MailgunContracts2.V1.Analytics.Tags.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(_ request: MailgunContracts2.V1.Analytics.Tags.Request.Delete) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.Analytics.Tags: HTTP.Interface {}

extension MailgunContracts2.V1.Analytics.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/analytics/tags"
        HTTP.Body.json(MailgunContracts2.V1.Analytics.Tags.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Analytics.Tags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/analytics/tags"
        HTTP.Body.json(MailgunContracts2.V1.Analytics.Tags.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.Analytics.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/analytics/tags"
        HTTP.Body.json(MailgunContracts2.V1.Analytics.Tags.Request.Delete.self)
    }
}

extension MailgunContracts2.V1.Analytics.Tags {
    public enum Request {}
}

extension MailgunContracts2.V1.Analytics.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pagination: Mailgun.GithubComMailgunTagsApiPkgApiModelPagination?
        public var includeSubaccounts: Bool?
        public var includeMetrics: Bool?
        public var tag: String?

        public init(pagination: Mailgun.GithubComMailgunTagsApiPkgApiModelPagination? = nil, includeSubaccounts: Bool? = nil, includeMetrics: Bool? = nil, tag: String? = nil) {
            self.pagination = pagination
            self.includeSubaccounts = includeSubaccounts
            self.includeMetrics = includeMetrics
            self.tag = tag
        }
    }
}

extension MailgunContracts2.V1.Analytics.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var tag: String?
        public var description: String?

        public init(tag: String? = nil, description: String? = nil) {
            self.tag = tag
            self.description = description
        }
    }
}

extension MailgunContracts2.V1.Analytics.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var tag: String?

        public init(tag: String? = nil) {
            self.tag = tag
        }
    }
}
