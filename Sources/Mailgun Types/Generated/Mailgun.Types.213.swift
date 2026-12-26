public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsClientGolangMetrics: Hashable, Sendable, JSON.Coded {
        public var acceptedIncomingCount: Int64?
        public var acceptedOutgoingCount: Int64?
        public var acceptedCount: Int64?
        public var deliveredSmtpCount: Int64?
        public var deliveredHttpCount: Int64?
        public var deliveredOptimizedCount: Int64?
        public var deliveredCount: Int64?
        public var storedCount: Int64?
        public var sentCount: Int64?
        public var openedCount: Int64?
        public var clickedCount: Int64?
        public var uniqueOpenedCount: Int64?
        public var uniqueClickedCount: Int64?
        public var unsubscribedCount: Int64?
        public var complainedCount: Int64?
        public var failedCount: Int64?
        public var temporaryFailedCount: Int64?
        public var permanentFailedCount: Int64?
        public var espBlockCount: Int64?
        public var temporaryFailedEspBlockCount: Int64?
        public var permanentFailedEspBlockCount: Int64?
        public var rateLimitCount: Int64?
        public var webhookCount: Int64?
        public var permanentFailedOptimizedCount: Int64?
        public var permanentFailedOldCount: Int64?
        public var bouncedCount: Int64?
        public var hardBouncesCount: Int64?
        public var softBouncesCount: Int64?
        public var delayedBounceCount: Int64?
        public var suppressedBouncesCount: Int64?
        public var suppressedUnsubscribedCount: Int64?
        public var suppressedComplaintsCount: Int64?
        public var deliveredFirstAttemptCount: Int64?
        public var delayedFirstAttemptCount: Int64?
        public var deliveredSubsequentCount: Int64?
        public var deliveredTwoPlusAttemptsCount: Int64?
        public var processedCount: Int64?
        public var deliveredRate: String?
        public var openedRate: String?
        public var clickedRate: String?
        public var uniqueOpenedRate: String?
        public var uniqueClickedRate: String?
        public var unsubscribedRate: String?
        public var complainedRate: String?
        public var bounceRate: String?
        public var hardBounceRate: String?
        public var softBounceRate: String?
        public var failRate: String?
        public var permanentFailRate: String?
        public var temporaryFailRate: String?
        public var delayedRate: String?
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
        public var accessibilityCount: Int64?
        public var accessibilityFailedCount: Int64?
        public var imageValidationCount: Int64?
        public var imageValidationFailedCount: Int64?

        public init(
            acceptedIncomingCount: Int64? = nil,
            acceptedOutgoingCount: Int64? = nil,
            acceptedCount: Int64? = nil,
            deliveredSmtpCount: Int64? = nil,
            deliveredHttpCount: Int64? = nil,
            deliveredOptimizedCount: Int64? = nil,
            deliveredCount: Int64? = nil,
            storedCount: Int64? = nil,
            sentCount: Int64? = nil,
            openedCount: Int64? = nil,
            clickedCount: Int64? = nil,
            uniqueOpenedCount: Int64? = nil,
            uniqueClickedCount: Int64? = nil,
            unsubscribedCount: Int64? = nil,
            complainedCount: Int64? = nil,
            failedCount: Int64? = nil,
            temporaryFailedCount: Int64? = nil,
            permanentFailedCount: Int64? = nil,
            espBlockCount: Int64? = nil,
            temporaryFailedEspBlockCount: Int64? = nil,
            permanentFailedEspBlockCount: Int64? = nil,
            rateLimitCount: Int64? = nil,
            webhookCount: Int64? = nil,
            permanentFailedOptimizedCount: Int64? = nil,
            permanentFailedOldCount: Int64? = nil,
            bouncedCount: Int64? = nil,
            hardBouncesCount: Int64? = nil,
            softBouncesCount: Int64? = nil,
            delayedBounceCount: Int64? = nil,
            suppressedBouncesCount: Int64? = nil,
            suppressedUnsubscribedCount: Int64? = nil,
            suppressedComplaintsCount: Int64? = nil,
            deliveredFirstAttemptCount: Int64? = nil,
            delayedFirstAttemptCount: Int64? = nil,
            deliveredSubsequentCount: Int64? = nil,
            deliveredTwoPlusAttemptsCount: Int64? = nil,
            processedCount: Int64? = nil,
            deliveredRate: String? = nil,
            openedRate: String? = nil,
            clickedRate: String? = nil,
            uniqueOpenedRate: String? = nil,
            uniqueClickedRate: String? = nil,
            unsubscribedRate: String? = nil,
            complainedRate: String? = nil,
            bounceRate: String? = nil,
            hardBounceRate: String? = nil,
            softBounceRate: String? = nil,
            failRate: String? = nil,
            permanentFailRate: String? = nil,
            temporaryFailRate: String? = nil,
            delayedRate: String? = nil,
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
            accessibilityCount: Int64? = nil,
            accessibilityFailedCount: Int64? = nil,
            imageValidationCount: Int64? = nil,
            imageValidationFailedCount: Int64? = nil
        ) {
            self.acceptedIncomingCount = acceptedIncomingCount
            self.acceptedOutgoingCount = acceptedOutgoingCount
            self.acceptedCount = acceptedCount
            self.deliveredSmtpCount = deliveredSmtpCount
            self.deliveredHttpCount = deliveredHttpCount
            self.deliveredOptimizedCount = deliveredOptimizedCount
            self.deliveredCount = deliveredCount
            self.storedCount = storedCount
            self.sentCount = sentCount
            self.openedCount = openedCount
            self.clickedCount = clickedCount
            self.uniqueOpenedCount = uniqueOpenedCount
            self.uniqueClickedCount = uniqueClickedCount
            self.unsubscribedCount = unsubscribedCount
            self.complainedCount = complainedCount
            self.failedCount = failedCount
            self.temporaryFailedCount = temporaryFailedCount
            self.permanentFailedCount = permanentFailedCount
            self.espBlockCount = espBlockCount
            self.temporaryFailedEspBlockCount = temporaryFailedEspBlockCount
            self.permanentFailedEspBlockCount = permanentFailedEspBlockCount
            self.rateLimitCount = rateLimitCount
            self.webhookCount = webhookCount
            self.permanentFailedOptimizedCount = permanentFailedOptimizedCount
            self.permanentFailedOldCount = permanentFailedOldCount
            self.bouncedCount = bouncedCount
            self.hardBouncesCount = hardBouncesCount
            self.softBouncesCount = softBouncesCount
            self.delayedBounceCount = delayedBounceCount
            self.suppressedBouncesCount = suppressedBouncesCount
            self.suppressedUnsubscribedCount = suppressedUnsubscribedCount
            self.suppressedComplaintsCount = suppressedComplaintsCount
            self.deliveredFirstAttemptCount = deliveredFirstAttemptCount
            self.delayedFirstAttemptCount = delayedFirstAttemptCount
            self.deliveredSubsequentCount = deliveredSubsequentCount
            self.deliveredTwoPlusAttemptsCount = deliveredTwoPlusAttemptsCount
            self.processedCount = processedCount
            self.deliveredRate = deliveredRate
            self.openedRate = openedRate
            self.clickedRate = clickedRate
            self.uniqueOpenedRate = uniqueOpenedRate
            self.uniqueClickedRate = uniqueClickedRate
            self.unsubscribedRate = unsubscribedRate
            self.complainedRate = complainedRate
            self.bounceRate = bounceRate
            self.hardBounceRate = hardBounceRate
            self.softBounceRate = softBounceRate
            self.failRate = failRate
            self.permanentFailRate = permanentFailRate
            self.temporaryFailRate = temporaryFailRate
            self.delayedRate = delayedRate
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
            self.accessibilityCount = accessibilityCount
            self.accessibilityFailedCount = accessibilityFailedCount
            self.imageValidationCount = imageValidationCount
            self.imageValidationFailedCount = imageValidationFailedCount
        }
    }
}
