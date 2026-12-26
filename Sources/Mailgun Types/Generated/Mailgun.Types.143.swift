public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsStatsItem: Hashable, Sendable, JSON.Coded {
        public var time: String
        public var accepted: Mailgun.GithubComMailgunScoutModelStatsAccepted?
        public var delivered: Mailgun.GithubComMailgunScoutModelStatsDelivered?
        public var failed: Mailgun.GithubComMailgunScoutModelStatsFailed?
        public var stored: Mailgun.GithubComMailgunScoutModelStatsStored?
        public var opened: Mailgun.GithubComMailgunScoutModelStatsOpened?
        public var clicked: Mailgun.GithubComMailgunScoutModelStatsClicked?
        public var unsubscribed: Mailgun.GithubComMailgunScoutModelStatsUnsubscribed?
        public var complained: Mailgun.GithubComMailgunScoutModelStatsComplained?
        public var campaign: Mailgun.GithubComMailgunScoutModelStatsCampaign?
        public var emailValidation: Mailgun.GithubComMailgunScoutModelStatsEmailValidation?
        public var seedTest: Mailgun.GithubComMailgunScoutModelStatsSeedTest?
        public var ipBlocklistMonitoring: Mailgun.GithubComMailgunScoutModelStatsBlocklistMonitoring?
        public var domainBlocklistMonitoring: Mailgun.GithubComMailgunScoutModelStatsBlocklistMonitoring?
        public var emailPreview: Mailgun.GithubComMailgunScoutModelStatsEmailPreview?
        public var emailPreviewFailed: Mailgun.GithubComMailgunScoutModelStatsEmailPreviewFailed?
        public var linkValidation: Mailgun.GithubComMailgunScoutModelStatsLinkValidation?
        public var linkValidationFailed: Mailgun.GithubComMailgunScoutModelStatsLinkValidationFailed?

        public init(
            time: String,
            accepted: Mailgun.GithubComMailgunScoutModelStatsAccepted? = nil,
            delivered: Mailgun.GithubComMailgunScoutModelStatsDelivered? = nil,
            failed: Mailgun.GithubComMailgunScoutModelStatsFailed? = nil,
            stored: Mailgun.GithubComMailgunScoutModelStatsStored? = nil,
            opened: Mailgun.GithubComMailgunScoutModelStatsOpened? = nil,
            clicked: Mailgun.GithubComMailgunScoutModelStatsClicked? = nil,
            unsubscribed: Mailgun.GithubComMailgunScoutModelStatsUnsubscribed? = nil,
            complained: Mailgun.GithubComMailgunScoutModelStatsComplained? = nil,
            campaign: Mailgun.GithubComMailgunScoutModelStatsCampaign? = nil,
            emailValidation: Mailgun.GithubComMailgunScoutModelStatsEmailValidation? = nil,
            seedTest: Mailgun.GithubComMailgunScoutModelStatsSeedTest? = nil,
            ipBlocklistMonitoring: Mailgun.GithubComMailgunScoutModelStatsBlocklistMonitoring? = nil,
            domainBlocklistMonitoring: Mailgun.GithubComMailgunScoutModelStatsBlocklistMonitoring? = nil,
            emailPreview: Mailgun.GithubComMailgunScoutModelStatsEmailPreview? = nil,
            emailPreviewFailed: Mailgun.GithubComMailgunScoutModelStatsEmailPreviewFailed? = nil,
            linkValidation: Mailgun.GithubComMailgunScoutModelStatsLinkValidation? = nil,
            linkValidationFailed: Mailgun.GithubComMailgunScoutModelStatsLinkValidationFailed? = nil
        ) {
            self.time = time
            self.accepted = accepted
            self.delivered = delivered
            self.failed = failed
            self.stored = stored
            self.opened = opened
            self.clicked = clicked
            self.unsubscribed = unsubscribed
            self.complained = complained
            self.campaign = campaign
            self.emailValidation = emailValidation
            self.seedTest = seedTest
            self.ipBlocklistMonitoring = ipBlocklistMonitoring
            self.domainBlocklistMonitoring = domainBlocklistMonitoring
            self.emailPreview = emailPreview
            self.emailPreviewFailed = emailPreviewFailed
            self.linkValidation = linkValidation
            self.linkValidationFailed = linkValidationFailed
        }
    }
}
