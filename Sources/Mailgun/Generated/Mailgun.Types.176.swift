import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBounceClassificationEntitiesMetricsItem: Hashable, Sendable, JSON.Coded {
        public var metrics: Mailgun.GithubComMailgunBounceClassificationEntitiesMetricsItem.Metrics
        @Named("account.id")
        public var accountId: String?
        @Named("account.name")
        public var accountName: String?
        @Named("entity-name")
        public var entityName: String?
        @Named("recipient-provider")
        public var recipientProvider: String?
        @Named("recipient-domain")
        public var recipientDomain: String?
        @Named("domain.name")
        public var domainName: String?
        @Named("envelope.i-ip-pool-id")
        public var envelopeIIpPoolId: String?
        @Named("envelope.i-ip-pool-name")
        public var envelopeIIpPoolName: String?
        @Named("envelope.sending-ip")
        public var envelopeSendingIp: String?
        public var timestamp: String?
        public var tags: String?
        public var tag: String?
        public var criticality: String?
        public var severity: String?
        public var category: String?
        @Named("group-id")
        public var groupId: String?
        @Named("sample-text")
        public var sampleText: String?
        public var explanation: String?

        public init(
            metrics: Mailgun.GithubComMailgunBounceClassificationEntitiesMetricsItem.Metrics,
            accountId: String? = nil,
            accountName: String? = nil,
            entityName: String? = nil,
            recipientProvider: String? = nil,
            recipientDomain: String? = nil,
            domainName: String? = nil,
            envelopeIIpPoolId: String? = nil,
            envelopeIIpPoolName: String? = nil,
            envelopeSendingIp: String? = nil,
            timestamp: String? = nil,
            tags: String? = nil,
            tag: String? = nil,
            criticality: String? = nil,
            severity: String? = nil,
            category: String? = nil,
            groupId: String? = nil,
            sampleText: String? = nil,
            explanation: String? = nil
        ) {
            self.metrics = metrics
            self.accountId = accountId
            self.accountName = accountName
            self.entityName = entityName
            self.recipientProvider = recipientProvider
            self.recipientDomain = recipientDomain
            self.domainName = domainName
            self.envelopeIIpPoolId = envelopeIIpPoolId
            self.envelopeIIpPoolName = envelopeIIpPoolName
            self.envelopeSendingIp = envelopeSendingIp
            self.timestamp = timestamp
            self.tags = tags
            self.tag = tag
            self.criticality = criticality
            self.severity = severity
            self.category = category
            self.groupId = groupId
            self.sampleText = sampleText
            self.explanation = explanation
        }
    }
}

extension Mailgun.GithubComMailgunBounceClassificationEntitiesMetricsItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var criticalBounceCount: Int64
        public var nonCriticalBounceCount: Int64
        public var criticalDelayCount: Int64
        public var nonCriticalDelayCount: Int64
        public var classifiedFailuresCount: Int64
        public var deliveredSmtpCount: Int64?
        public var criticalBounceRate: Int64?
        public var nonCriticalBounceRate: Int64?
        public var criticalDelayRate: Int64?
        public var nonCriticalDelayRate: Int64?

        public init(
            criticalBounceCount: Int64,
            nonCriticalBounceCount: Int64,
            criticalDelayCount: Int64,
            nonCriticalDelayCount: Int64,
            classifiedFailuresCount: Int64,
            deliveredSmtpCount: Int64? = nil,
            criticalBounceRate: Int64? = nil,
            nonCriticalBounceRate: Int64? = nil,
            criticalDelayRate: Int64? = nil,
            nonCriticalDelayRate: Int64? = nil
        ) {
            self.criticalBounceCount = criticalBounceCount
            self.nonCriticalBounceCount = nonCriticalBounceCount
            self.criticalDelayCount = criticalDelayCount
            self.nonCriticalDelayCount = nonCriticalDelayCount
            self.classifiedFailuresCount = classifiedFailuresCount
            self.deliveredSmtpCount = deliveredSmtpCount
            self.criticalBounceRate = criticalBounceRate
            self.nonCriticalBounceRate = nonCriticalBounceRate
            self.criticalDelayRate = criticalDelayRate
            self.nonCriticalDelayRate = nonCriticalDelayRate
        }
    }
}
