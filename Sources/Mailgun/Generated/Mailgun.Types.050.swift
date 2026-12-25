public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var id: String
        public var quantity: Int64
        public var recordsProcessed: Int64
        public var isPreview: Bool?
        public var downloadUrl: Mailgun.GetResponse.DownloadUrl?
        public var status: String?
        public var summary: Mailgun.GetResponse.Summary?
        public var reason: String?

        public init(
            createdAt: Int64,
            id: String,
            quantity: Int64,
            recordsProcessed: Int64,
            isPreview: Bool? = nil,
            downloadUrl: Mailgun.GetResponse.DownloadUrl? = nil,
            status: String? = nil,
            summary: Mailgun.GetResponse.Summary? = nil,
            reason: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.quantity = quantity
            self.recordsProcessed = recordsProcessed
            self.isPreview = isPreview
            self.downloadUrl = downloadUrl
            self.status = status
            self.summary = summary
            self.reason = reason
        }
    }
}

extension Mailgun.GetResponse.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Engagement: Hashable, Sendable, JSON.Coded {
        public var noData: Int64
        public var highlyEngaged: Int64
        public var engaged: Int64
        public var bot: Int64
        public var complainer: Int64
        public var disengaged: Int64

        public init(noData: Int64, highlyEngaged: Int64, engaged: Int64, bot: Int64, complainer: Int64, disengaged: Int64) {
            self.noData = noData
            self.highlyEngaged = highlyEngaged
            self.engaged = engaged
            self.bot = bot
            self.complainer = complainer
            self.disengaged = disengaged
        }
    }
}

extension Mailgun.GetResponse.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var unknown: Int64
        public var catchAll: Int64
        public var deliverable: Int64
        public var doNotSend: Int64
        public var undeliverable: Int64
        public var acceptAll: Int64

        public init(unknown: Int64, catchAll: Int64, deliverable: Int64, doNotSend: Int64, undeliverable: Int64, acceptAll: Int64) {
            self.unknown = unknown
            self.catchAll = catchAll
            self.deliverable = deliverable
            self.doNotSend = doNotSend
            self.undeliverable = undeliverable
            self.acceptAll = acceptAll
        }
    }
}

extension Mailgun.GetResponse.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Risk: Hashable, Sendable, JSON.Coded {
        public var unknown: Int64
        public var high: Int64
        public var low: Int64
        public var medium: Int64

        public init(unknown: Int64, high: Int64, low: Int64, medium: Int64) {
            self.unknown = unknown
            self.high = high
            self.low = low
            self.medium = medium
        }
    }
}

extension Mailgun.GetResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DownloadUrl: Hashable, Sendable, JSON.Coded {
        public var json: String
        public var csv: String

        public init(json: String, csv: String) {
            self.json = json
            self.csv = csv
        }
    }
}

extension Mailgun.GetResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var engagement: Mailgun.GetResponse.Summary.Engagement?
        public var result: Mailgun.GetResponse.Summary.Result?
        public var risk: Mailgun.GetResponse.Summary.Risk?

        public init(engagement: Mailgun.GetResponse.Summary.Engagement? = nil, result: Mailgun.GetResponse.Summary.Result? = nil, risk: Mailgun.GetResponse.Summary.Risk? = nil) {
            self.engagement = engagement
            self.result = result
            self.risk = risk
        }
    }
}
