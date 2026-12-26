import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(domainName: String, _ query: MailgunContracts1.V3.Events.Request.GetQuery) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Events.Reply.Get
        }
    }
}

extension MailgunContracts1.V3.Events: HTTP.Interface {}

extension MailgunContracts1.V3.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/ips/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "events"
        HTTP.Query.form(MailgunContracts1.V3.Events.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Events {
    public enum Request {}
}

extension MailgunContracts1.V3.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var begin: String?
        public var end: String?
        public var ascending: MailgunContracts1.V3.Events.Request.GetQuery.Ascending?
        public var limit: Int64?
        public var event: String?
        public var list: String?
        public var attachment: String?
        public var from: String?
        @Named("message-id")
        public var messageId: String?
        public var subject: String?
        public var to: String?
        public var size: String?
        public var recipient: String?
        public var recipients: String?
        public var tags: String?
        public var severity: MailgunContracts1.V3.Events.Request.GetQuery.Severity?

        public init(
            begin: String? = nil,
            end: String? = nil,
            ascending: MailgunContracts1.V3.Events.Request.GetQuery.Ascending? = nil,
            limit: Int64? = nil,
            event: String? = nil,
            list: String? = nil,
            attachment: String? = nil,
            from: String? = nil,
            messageId: String? = nil,
            subject: String? = nil,
            to: String? = nil,
            size: String? = nil,
            recipient: String? = nil,
            recipients: String? = nil,
            tags: String? = nil,
            severity: MailgunContracts1.V3.Events.Request.GetQuery.Severity? = nil
        ) {
            self.begin = begin
            self.end = end
            self.ascending = ascending
            self.limit = limit
            self.event = event
            self.list = list
            self.attachment = attachment
            self.from = from
            self.messageId = messageId
            self.subject = subject
            self.to = to
            self.size = size
            self.recipient = recipient
            self.recipients = recipients
            self.tags = tags
            self.severity = severity
        }
    }
}

extension MailgunContracts1.V3.Events {
    public enum Reply {}
}

extension MailgunContracts1.V3.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.EventResponse]?
        public var paging: MailgunContracts1.V3.Events.Reply.Get.Paging?

        public init(items: [Mailgun.EventResponse]? = nil, paging: MailgunContracts1.V3.Events.Reply.Get.Paging? = nil) {
            self.items = items
            self.paging = paging
        }
    }
}

extension MailgunContracts1.V3.Events.Request.GetQuery.Ascending {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Events.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Events.Request.GetQuery {
    public enum Ascending: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
    }
}

extension MailgunContracts1.V3.Events.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case temporary
        case permanent
    }
}

extension MailgunContracts1.V3.Events.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var previous: String?

        public init(next: String? = nil, previous: String? = nil) {
            self.next = next
            self.previous = previous
        }
    }
}
