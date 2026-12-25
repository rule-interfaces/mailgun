import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V1.Analytics {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mailgun.API.V1.Analytics.Logs.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunLogsApiPkgApiModelLogsResponse
        }
    }
}

extension Mailgun.API.V1.Analytics.Logs: HTTP.Interface {}

extension Mailgun.API.V1.Analytics.Logs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/analytics/logs"
        HTTP.Body.json(Mailgun.API.V1.Analytics.Logs.Request.Create.self)
    }
}

extension Mailgun.API.V1.Analytics.Logs {
    public enum Request {}
}

extension Mailgun.API.V1.Analytics.Logs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var duration: String
        public var start: String?
        public var end: String?
        public var events: [Mailgun.API.V1.Analytics.Logs.Request.Create.Events]?
        public var metricEvents: [Mailgun.API.V1.Analytics.Logs.Request.Create.MetricEvents]?
        public var filter: Mailgun.API.V1.Analytics.Logs.Request.Create.Filter?
        public var includeSubaccounts: Bool?
        public var includeTotals: Bool?
        public var pagination: Mailgun.GithubComMailgunLogsApiPkgApiModelPagination?

        public init(
            duration: String,
            start: String? = nil,
            end: String? = nil,
            events: [Mailgun.API.V1.Analytics.Logs.Request.Create.Events]? = nil,
            metricEvents: [Mailgun.API.V1.Analytics.Logs.Request.Create.MetricEvents]? = nil,
            filter: Mailgun.API.V1.Analytics.Logs.Request.Create.Filter? = nil,
            includeSubaccounts: Bool? = nil,
            includeTotals: Bool? = nil,
            pagination: Mailgun.GithubComMailgunLogsApiPkgApiModelPagination? = nil
        ) {
            self.duration = duration
            self.start = start
            self.end = end
            self.events = events
            self.metricEvents = metricEvents
            self.filter = filter
            self.includeSubaccounts = includeSubaccounts
            self.includeTotals = includeTotals
            self.pagination = pagination
        }
    }
}

extension Mailgun.API.V1.Analytics.Logs.Request.Create {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case accepted
        case delivered
        case failed
        case opened
        case uniqueOpened
        case clicked
        case uniqueClicked
        case unsubscribed
        case complained
        case rejected
        case stored
        case emailValidation
        case listUploaded
        case listMemberUploaded
        case listMemberUploadError
        case trapped
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "accepted": .accepted
                case "delivered": .delivered
                case "failed": .failed
                case "opened": .opened
                case "unique_opened": .uniqueOpened
                case "clicked": .clicked
                case "unique_clicked": .uniqueClicked
                case "unsubscribed": .unsubscribed
                case "complained": .complained
                case "rejected": .rejected
                case "stored": .stored
                case "email_validation": .emailValidation
                case "list_uploaded": .listUploaded
                case "list_member_uploaded": .listMemberUploaded
                case "list_member_upload_error": .listMemberUploadError
                case "trapped": .trapped
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .accepted: "accepted"
            case .delivered: "delivered"
            case .failed: "failed"
            case .opened: "opened"
            case .uniqueOpened: "unique_opened"
            case .clicked: "clicked"
            case .uniqueClicked: "unique_clicked"
            case .unsubscribed: "unsubscribed"
            case .complained: "complained"
            case .rejected: "rejected"
            case .stored: "stored"
            case .emailValidation: "email_validation"
            case .listUploaded: "list_uploaded"
            case .listMemberUploaded: "list_member_uploaded"
            case .listMemberUploadError: "list_member_upload_error"
            case .trapped: "trapped"
            case .other(let value): value
            }
        }
    }
}

extension Mailgun.API.V1.Analytics.Logs.Request.Create {
    public enum MetricEvents: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case acceptedIncoming
        case acceptedOutgoing
        case accepted
        case deliveredSmtp
        case deliveredHttp
        case deliveredOptimized
        case delivered
        case stored
        case opened
        case clicked
        case uniqueOpened
        case uniqueClicked
        case complained
        case unsubscribed
        case failed
        case processed
        case sent
        case temporaryFailed
        case permanentFailed
        case espBlock
        case temporaryFailedEspBlock
        case permanentFailedEspBlock
        case webhookFailure
        case permanentFailedOptimized
        case permanentFailedOld
        case bounced
        case hardBounces
        case softBounces
        case delayedBounce
        case suppressedBounces
        case suppressedUnsubscribed
        case suppressedComplaints
        case deliveredFirstAttempt
        case deliveredSubsequent
        case deliveredTwoPlusAttempts
        case delayedFirstAttempt
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "accepted_incoming": .acceptedIncoming
                case "accepted_outgoing": .acceptedOutgoing
                case "accepted": .accepted
                case "delivered_smtp": .deliveredSmtp
                case "delivered_http": .deliveredHttp
                case "delivered_optimized": .deliveredOptimized
                case "delivered": .delivered
                case "stored": .stored
                case "opened": .opened
                case "clicked": .clicked
                case "unique_opened": .uniqueOpened
                case "unique_clicked": .uniqueClicked
                case "complained": .complained
                case "unsubscribed": .unsubscribed
                case "failed": .failed
                case "processed": .processed
                case "sent": .sent
                case "temporary_failed": .temporaryFailed
                case "permanent_failed": .permanentFailed
                case "esp_block": .espBlock
                case "temporary_failed_esp_block": .temporaryFailedEspBlock
                case "permanent_failed_esp_block": .permanentFailedEspBlock
                case "webhook_failure": .webhookFailure
                case "permanent_failed_optimized": .permanentFailedOptimized
                case "permanent_failed_old": .permanentFailedOld
                case "bounced": .bounced
                case "hard_bounces": .hardBounces
                case "soft_bounces": .softBounces
                case "delayed_bounce": .delayedBounce
                case "suppressed_bounces": .suppressedBounces
                case "suppressed_unsubscribed": .suppressedUnsubscribed
                case "suppressed_complaints": .suppressedComplaints
                case "delivered_first_attempt": .deliveredFirstAttempt
                case "delivered_subsequent": .deliveredSubsequent
                case "delivered_two_plus_attempts": .deliveredTwoPlusAttempts
                case "delayed_first_attempt": .delayedFirstAttempt
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .acceptedIncoming: "accepted_incoming"
            case .acceptedOutgoing: "accepted_outgoing"
            case .accepted: "accepted"
            case .deliveredSmtp: "delivered_smtp"
            case .deliveredHttp: "delivered_http"
            case .deliveredOptimized: "delivered_optimized"
            case .delivered: "delivered"
            case .stored: "stored"
            case .opened: "opened"
            case .clicked: "clicked"
            case .uniqueOpened: "unique_opened"
            case .uniqueClicked: "unique_clicked"
            case .complained: "complained"
            case .unsubscribed: "unsubscribed"
            case .failed: "failed"
            case .processed: "processed"
            case .sent: "sent"
            case .temporaryFailed: "temporary_failed"
            case .permanentFailed: "permanent_failed"
            case .espBlock: "esp_block"
            case .temporaryFailedEspBlock: "temporary_failed_esp_block"
            case .permanentFailedEspBlock: "permanent_failed_esp_block"
            case .webhookFailure: "webhook_failure"
            case .permanentFailedOptimized: "permanent_failed_optimized"
            case .permanentFailedOld: "permanent_failed_old"
            case .bounced: "bounced"
            case .hardBounces: "hard_bounces"
            case .softBounces: "soft_bounces"
            case .delayedBounce: "delayed_bounce"
            case .suppressedBounces: "suppressed_bounces"
            case .suppressedUnsubscribed: "suppressed_unsubscribed"
            case .suppressedComplaints: "suppressed_complaints"
            case .deliveredFirstAttempt: "delivered_first_attempt"
            case .deliveredSubsequent: "delivered_subsequent"
            case .deliveredTwoPlusAttempts: "delivered_two_plus_attempts"
            case .delayedFirstAttempt: "delayed_first_attempt"
            case .other(let value): value
            }
        }
    }
}

extension Mailgun.API.V1.Analytics.Logs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("AND")
        public var aND: [Mailgun.GithubComMailgunLogsApiPkgApiModelFilterPredicate]

        public init(aND: [Mailgun.GithubComMailgunLogsApiPkgApiModelFilterPredicate]) {
            self.aND = aND
        }
    }
}
