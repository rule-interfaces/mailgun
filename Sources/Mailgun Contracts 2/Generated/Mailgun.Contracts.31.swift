import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Analytics.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAnalyticsInternalApiUsageMetricsResponse
        }
    }
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics: HTTP.Interface {}

extension MailgunContracts2.V1.Analytics.Usage.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/analytics/usage/metrics"
        HTTP.Body.json(MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics {
    public enum Request {}
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?
        public var dimensions: [MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Dimensions]?
        public var metrics: [MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Metrics]?
        public var filter: MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Filter?
        public var includeSubaccounts: Bool?
        public var includeAggregates: Bool?

        public init(
            start: String? = nil,
            end: String? = nil,
            resolution: String? = nil,
            duration: String? = nil,
            dimensions: [MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Dimensions]? = nil,
            metrics: [MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Metrics]? = nil,
            filter: MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Filter? = nil,
            includeSubaccounts: Bool? = nil,
            includeAggregates: Bool? = nil
        ) {
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
            self.dimensions = dimensions
            self.metrics = metrics
            self.filter = filter
            self.includeSubaccounts = includeSubaccounts
            self.includeAggregates = includeAggregates
        }
    }
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Dimensions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subaccount": .subaccount
            case "time": .time
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subaccount: "subaccount"
        case .time: "time"
        case .other(let value): value
        }
    }
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create.Metrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_validation_count": .emailValidationCount
            case "email_validation_public_count": .emailValidationPublicCount
            case "email_validation_valid_count": .emailValidationValidCount
            case "email_validation_single_count": .emailValidationSingleCount
            case "email_validation_bulk_count": .emailValidationBulkCount
            case "email_validation_list_count": .emailValidationListCount
            case "email_validation_mailgun_count": .emailValidationMailgunCount
            case "email_validation_mailjet_count": .emailValidationMailjetCount
            case "email_preview_count": .emailPreviewCount
            case "email_preview_failed_count": .emailPreviewFailedCount
            case "link_validation_count": .linkValidationCount
            case "link_validation_failed_count": .linkValidationFailedCount
            case "seed_test_count": .seedTestCount
            case "ip_blocklist_monitoring_count": .ipBlocklistMonitoringCount
            case "domain_blocklist_monitoring_count": .domainBlocklistMonitoringCount
            case "accessibility_count": .accessibilityCount
            case "accessibility_failed_count": .accessibilityFailedCount
            case "image_validation_count": .imageValidationCount
            case "image_validation_failed_count": .imageValidationFailedCount
            case "spam_content_check_count": .spamContentCheckCount
            case "spam_content_check_failed_count": .spamContentCheckFailedCount
            case "archived_count": .archivedCount
            case "processed_count": .processedCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailValidationCount: "email_validation_count"
        case .emailValidationPublicCount: "email_validation_public_count"
        case .emailValidationValidCount: "email_validation_valid_count"
        case .emailValidationSingleCount: "email_validation_single_count"
        case .emailValidationBulkCount: "email_validation_bulk_count"
        case .emailValidationListCount: "email_validation_list_count"
        case .emailValidationMailgunCount: "email_validation_mailgun_count"
        case .emailValidationMailjetCount: "email_validation_mailjet_count"
        case .emailPreviewCount: "email_preview_count"
        case .emailPreviewFailedCount: "email_preview_failed_count"
        case .linkValidationCount: "link_validation_count"
        case .linkValidationFailedCount: "link_validation_failed_count"
        case .seedTestCount: "seed_test_count"
        case .ipBlocklistMonitoringCount: "ip_blocklist_monitoring_count"
        case .domainBlocklistMonitoringCount: "domain_blocklist_monitoring_count"
        case .accessibilityCount: "accessibility_count"
        case .accessibilityFailedCount: "accessibility_failed_count"
        case .imageValidationCount: "image_validation_count"
        case .imageValidationFailedCount: "image_validation_failed_count"
        case .spamContentCheckCount: "spam_content_check_count"
        case .spamContentCheckFailedCount: "spam_content_check_failed_count"
        case .archivedCount: "archived_count"
        case .processedCount: "processed_count"
        case .other(let value): value
        }
    }
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create {
    public enum Dimensions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subaccount
        case time
        case other(String)
    }
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create {
    public enum Metrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailValidationCount
        case emailValidationPublicCount
        case emailValidationValidCount
        case emailValidationSingleCount
        case emailValidationBulkCount
        case emailValidationListCount
        case emailValidationMailgunCount
        case emailValidationMailjetCount
        case emailPreviewCount
        case emailPreviewFailedCount
        case linkValidationCount
        case linkValidationFailedCount
        case seedTestCount
        case ipBlocklistMonitoringCount
        case domainBlocklistMonitoringCount
        case accessibilityCount
        case accessibilityFailedCount
        case imageValidationCount
        case imageValidationFailedCount
        case spamContentCheckCount
        case spamContentCheckFailedCount
        case archivedCount
        case processedCount
        case other(String)
    }
}

extension MailgunContracts2.V1.Analytics.Usage.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("AND")
        public var and: [Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate]

        public init(and: [Mailgun.GithubComMailgunAnalyticsClientGolangFilterPredicate]) {
            self.and = and
        }
    }
}
