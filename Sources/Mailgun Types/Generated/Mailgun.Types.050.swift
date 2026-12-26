public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int32
        public var id: String
        public var quantity: Int32
        public var recordsProcessed: Int32
        public var isPreview: Bool?
        public var downloadUrl: Mailgun.GetResponse.DownloadUrl?
        public var status: String?
        public var summary: Mailgun.GetResponse.Summary?
        public var reason: String?

        public init(
            createdAt: Int32,
            id: String,
            quantity: Int32,
            recordsProcessed: Int32,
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
        public var noData: Int32
        public var highlyEngaged: Int32
        public var engaged: Int32
        public var bot: Int32
        public var complainer: Int32
        public var disengaged: Int32

        public init(noData: Int32, highlyEngaged: Int32, engaged: Int32, bot: Int32, complainer: Int32, disengaged: Int32) {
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
        public var unknown: Int32
        public var catchAll: Int32
        public var deliverable: Int32
        public var doNotSend: Int32
        public var undeliverable: Int32
        public var acceptAll: Int32

        public init(unknown: Int32, catchAll: Int32, deliverable: Int32, doNotSend: Int32, undeliverable: Int32, acceptAll: Int32) {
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
        public var unknown: Int32
        public var high: Int32
        public var low: Int32
        public var medium: Int32

        public init(unknown: Int32, high: Int32, low: Int32, medium: Int32) {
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
