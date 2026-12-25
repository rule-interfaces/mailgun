public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelFilterPredicate: Hashable, Sendable, JSON.Coded {
        public var attribute: Mailgun.GithubComMailgunLogsApiPkgApiModelFilterPredicate.Attribute
        public var comparator: String
        public var values: [Mailgun.GithubComMailgunLogsApiPkgApiModelLabeledValue]

        public init(attribute: Mailgun.GithubComMailgunLogsApiPkgApiModelFilterPredicate.Attribute, comparator: String, values: [Mailgun.GithubComMailgunLogsApiPkgApiModelLabeledValue]) {
            self.attribute = attribute
            self.comparator = comparator
            self.values = values
        }
    }
}

extension Mailgun.GithubComMailgunLogsApiPkgApiModelFilterPredicate {
    public enum Attribute: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case id
        case domain
        case ip
        case ipPool
        case recipientDomain
        case recipientProvider
        case country
        case bot
        case device
        case subaccount
        case event
        case attachmentFilename
        case from
        case messageId
        case subject
        case mailingListAddress
        case to
        case size
        case recipient
        case tag
        case severity
        case userVariables
        case deliveredAt
        case deliveryStatusCode
        case deliveryStatusBounceType
        case deliveryStatusMessage
        case isRouted
        case iClassificationRuleId
        case iClassificationGroupId
        case recipients
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "id": .id
                case "domain": .domain
                case "ip": .ip
                case "ip_pool": .ipPool
                case "recipient_domain": .recipientDomain
                case "recipient_provider": .recipientProvider
                case "country": .country
                case "bot": .bot
                case "device": .device
                case "subaccount": .subaccount
                case "event": .event
                case "attachment_filename": .attachmentFilename
                case "from": .from
                case "message_id": .messageId
                case "subject": .subject
                case "mailing_list_address": .mailingListAddress
                case "to": .to
                case "size": .size
                case "recipient": .recipient
                case "tag": .tag
                case "severity": .severity
                case "user_variables": .userVariables
                case "delivered_at": .deliveredAt
                case "delivery_status_code": .deliveryStatusCode
                case "delivery_status_bounce_type": .deliveryStatusBounceType
                case "delivery_status_message": .deliveryStatusMessage
                case "is_routed": .isRouted
                case "i_classification_rule_id": .iClassificationRuleId
                case "i_classification_group_id": .iClassificationGroupId
                case "recipients": .recipients
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .id: "id"
            case .domain: "domain"
            case .ip: "ip"
            case .ipPool: "ip_pool"
            case .recipientDomain: "recipient_domain"
            case .recipientProvider: "recipient_provider"
            case .country: "country"
            case .bot: "bot"
            case .device: "device"
            case .subaccount: "subaccount"
            case .event: "event"
            case .attachmentFilename: "attachment_filename"
            case .from: "from"
            case .messageId: "message_id"
            case .subject: "subject"
            case .mailingListAddress: "mailing_list_address"
            case .to: "to"
            case .size: "size"
            case .recipient: "recipient"
            case .tag: "tag"
            case .severity: "severity"
            case .userVariables: "user_variables"
            case .deliveredAt: "delivered_at"
            case .deliveryStatusCode: "delivery_status_code"
            case .deliveryStatusBounceType: "delivery_status_bounce_type"
            case .deliveryStatusMessage: "delivery_status_message"
            case .isRouted: "is_routed"
            case .iClassificationRuleId: "i_classification_rule_id"
            case .iClassificationGroupId: "i_classification_group_id"
            case .recipients: "recipients"
            case .other(let value): value
            }
        }
    }
}
