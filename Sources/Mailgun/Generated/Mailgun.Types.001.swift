import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunInfluxHttpapiGetMessageResponseBasicExample: Hashable, Sendable, JSON.Coded {
        @Named("Content-Transfer-Encoding")
        public var contentTransferEncoding: String
        @Named("Content-Type")
        public var contentType: String
        @Named("From")
        public var from: String
        @Named("Message-Id")
        public var messageId: String
        @Named("Mime-Version")
        public var mimeVersion: String
        @Named("Subject")
        public var subject: String
        @Named("To")
        public var to: String
        @Named("X-Mailgun-Tag")
        public var xMailgunTag: String
        public var sender: String
        public var recipients: String
        @Named("body-html")
        public var bodyHtml: String
        @Named("body-plain")
        public var bodyPlain: String
        @Named("stripped-html")
        public var strippedHtml: String
        @Named("stripped-text")
        public var strippedText: String
        @Named("stripped-signature")
        public var strippedSignature: String
        @Named("message-headers")
        public var messageHeaders: [[String]]
        @Named("X-Mailgun-Template-Name")
        public var xMailgunTemplateName: String
        @Named("X-Mailgun-Template-Variables")
        public var xMailgunTemplateVariables: String

        public init(
            contentTransferEncoding: String,
            contentType: String,
            from: String,
            messageId: String,
            mimeVersion: String,
            subject: String,
            to: String,
            xMailgunTag: String,
            sender: String,
            recipients: String,
            bodyHtml: String,
            bodyPlain: String,
            strippedHtml: String,
            strippedText: String,
            strippedSignature: String,
            messageHeaders: [[String]],
            xMailgunTemplateName: String,
            xMailgunTemplateVariables: String
        ) {
            self.contentTransferEncoding = contentTransferEncoding
            self.contentType = contentType
            self.from = from
            self.messageId = messageId
            self.mimeVersion = mimeVersion
            self.subject = subject
            self.to = to
            self.xMailgunTag = xMailgunTag
            self.sender = sender
            self.recipients = recipients
            self.bodyHtml = bodyHtml
            self.bodyPlain = bodyPlain
            self.strippedHtml = strippedHtml
            self.strippedText = strippedText
            self.strippedSignature = strippedSignature
            self.messageHeaders = messageHeaders
            self.xMailgunTemplateName = xMailgunTemplateName
            self.xMailgunTemplateVariables = xMailgunTemplateVariables
        }
    }
}
