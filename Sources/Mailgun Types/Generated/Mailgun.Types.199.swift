public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsInternalApiUsageMetrics: Hashable, Sendable, JSON.Coded {
        public var processedCount: Int64?
        public var emailValidationCount: Int64?
        public var emailValidationPublicCount: Int64?
        public var emailValidationValidCount: Int64?
        public var emailValidationSingleCount: Int64?
        public var emailValidationBulkCount: Int64?
        public var emailValidationListCount: Int64?
        public var emailValidationMailgunCount: Int64?
        public var emailValidationMailjetCount: Int64?
        public var emailPreviewCount: Int64?
        public var emailPreviewFailedCount: Int64?
        public var linkValidationCount: Int64?
        public var linkValidationFailedCount: Int64?
        public var seedTestCount: Int64?
        public var ipBlocklistMonitoringCount: Int64?
        public var domainBlocklistMonitoringCount: Int64?

        public init(
            processedCount: Int64? = nil,
            emailValidationCount: Int64? = nil,
            emailValidationPublicCount: Int64? = nil,
            emailValidationValidCount: Int64? = nil,
            emailValidationSingleCount: Int64? = nil,
            emailValidationBulkCount: Int64? = nil,
            emailValidationListCount: Int64? = nil,
            emailValidationMailgunCount: Int64? = nil,
            emailValidationMailjetCount: Int64? = nil,
            emailPreviewCount: Int64? = nil,
            emailPreviewFailedCount: Int64? = nil,
            linkValidationCount: Int64? = nil,
            linkValidationFailedCount: Int64? = nil,
            seedTestCount: Int64? = nil,
            ipBlocklistMonitoringCount: Int64? = nil,
            domainBlocklistMonitoringCount: Int64? = nil
        ) {
            self.processedCount = processedCount
            self.emailValidationCount = emailValidationCount
            self.emailValidationPublicCount = emailValidationPublicCount
            self.emailValidationValidCount = emailValidationValidCount
            self.emailValidationSingleCount = emailValidationSingleCount
            self.emailValidationBulkCount = emailValidationBulkCount
            self.emailValidationListCount = emailValidationListCount
            self.emailValidationMailgunCount = emailValidationMailgunCount
            self.emailValidationMailjetCount = emailValidationMailjetCount
            self.emailPreviewCount = emailPreviewCount
            self.emailPreviewFailedCount = emailPreviewFailedCount
            self.linkValidationCount = linkValidationCount
            self.linkValidationFailedCount = linkValidationFailedCount
            self.seedTestCount = seedTestCount
            self.ipBlocklistMonitoringCount = ipBlocklistMonitoringCount
            self.domainBlocklistMonitoringCount = domainBlocklistMonitoringCount
        }
    }
}
