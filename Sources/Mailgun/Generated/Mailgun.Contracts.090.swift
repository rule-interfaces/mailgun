public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3 {
    public func callAsFunction(_ domainName: String) -> Mailgun.Path.V3.Item { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item {
    public func messages(
        from: String,
        to: [String],
        subject: String,
        attachment: [HTTP.Body.Multipart.File] = [],
        inline: [HTTP.Body.Multipart.File] = [],
        cc: [String]? = nil,
        bcc: [String]? = nil,
        text: String? = nil,
        html: String? = nil,
        ampHtml: String? = nil,
        template: String? = nil,
        tVersion: String? = nil,
        tText: String? = nil,
        tVariables: String? = nil,
        oTag: [String]? = nil,
        oDkim: MailgunContracts1.V3.Request.Messages.Values.ODkim? = nil,
        oSecondaryDkim: String? = nil,
        oSecondaryDkimPublic: String? = nil,
        oDeliverytime: String? = nil,
        oDeliverWithin: String? = nil,
        oDeliverytimeOptimizePeriod: String? = nil,
        oTimeZoneLocalize: String? = nil,
        oTestmode: String? = nil,
        oTracking: MailgunContracts1.V3.Request.Messages.Values.OTracking? = nil,
        oTrackingClicks: MailgunContracts1.V3.Request.Messages.Values.OTrackingClicks? = nil,
        oTrackingOpens: MailgunContracts1.V3.Request.Messages.Values.OTrackingOpens? = nil,
        oRequireTls: MailgunContracts1.V3.Request.Messages.Values.ORequireTls? = nil,
        oSkipVerification: MailgunContracts1.V3.Request.Messages.Values.OSkipVerification? = nil,
        oSendingIp: String? = nil,
        oSendingIpPool: String? = nil,
        oTrackingPixelLocationTop: MailgunContracts1.V3.Request.Messages.Values.OTrackingPixelLocationTop? = nil,
        oArchiveTo: String? = nil,
        oSuppressHeaders: String? = nil,
        recipientVariables: String? = nil,
        headers: [String: String] = [:],
        variables: [String: String] = [:],
        additional: [String: String] = [:]
    ) async throws(Mailgun.Failure) -> Mailgun.Queued {
        try await self.contract.v3.messages(
            domainName: self.domainName,
            MailgunContracts1.V3.Request.Messages(
                from: from,
                to: to,
                subject: subject,
                attachment: attachment,
                inline: inline,
                cc: cc,
                bcc: bcc,
                text: text,
                html: html,
                ampHtml: ampHtml,
                template: template,
                tVersion: tVersion,
                tText: tText,
                tVariables: tVariables,
                oTag: oTag,
                oDkim: oDkim,
                oSecondaryDkim: oSecondaryDkim,
                oSecondaryDkimPublic: oSecondaryDkimPublic,
                oDeliverytime: oDeliverytime,
                oDeliverWithin: oDeliverWithin,
                oDeliverytimeOptimizePeriod: oDeliverytimeOptimizePeriod,
                oTimeZoneLocalize: oTimeZoneLocalize,
                oTestmode: oTestmode,
                oTracking: oTracking,
                oTrackingClicks: oTrackingClicks,
                oTrackingOpens: oTrackingOpens,
                oRequireTls: oRequireTls,
                oSkipVerification: oSkipVerification,
                oSendingIp: oSendingIp,
                oSendingIpPool: oSendingIpPool,
                oTrackingPixelLocationTop: oTrackingPixelLocationTop,
                oArchiveTo: oArchiveTo,
                oSuppressHeaders: oSuppressHeaders,
                recipientVariables: recipientVariables,
                headers: headers,
                variables: variables,
                additional: additional
            )
        )
    }

    public func messagesMime(
        message: HTTP.Body.Multipart.File,
        to: [String],
        template: String? = nil,
        tVersion: String? = nil,
        tText: String? = nil,
        tVariables: String? = nil,
        oTag: [String]? = nil,
        oDkim: MailgunContracts1.V3.Request.MessagesMime.Values.ODkim? = nil,
        oSecondaryDkim: String? = nil,
        oSecondaryDkimPublic: String? = nil,
        oDeliverytime: String? = nil,
        oDeliverWithin: String? = nil,
        oDeliverytimeOptimizePeriod: String? = nil,
        oTimeZoneLocalize: String? = nil,
        oTestmode: String? = nil,
        oTracking: MailgunContracts1.V3.Request.MessagesMime.Values.OTracking? = nil,
        oTrackingClicks: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingClicks? = nil,
        oTrackingOpens: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingOpens? = nil,
        oRequireTls: MailgunContracts1.V3.Request.MessagesMime.Values.ORequireTls? = nil,
        oSkipVerification: MailgunContracts1.V3.Request.MessagesMime.Values.OSkipVerification? = nil,
        oSendingIp: String? = nil,
        oSendingIpPool: String? = nil,
        oTrackingPixelLocationTop: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingPixelLocationTop? = nil,
        oArchiveTo: String? = nil,
        oSuppressHeaders: String? = nil,
        recipientVariables: String? = nil,
        headers: [String: String] = [:],
        variables: [String: String] = [:],
        additional: [String: String] = [:]
    ) async throws(Mailgun.Failure) -> Mailgun.Queued {
        try await self.contract.v3.messagesMime(
            domainName: self.domainName,
            MailgunContracts1.V3.Request.MessagesMime(
                message: message,
                to: to,
                template: template,
                tVersion: tVersion,
                tText: tText,
                tVariables: tVariables,
                oTag: oTag,
                oDkim: oDkim,
                oSecondaryDkim: oSecondaryDkim,
                oSecondaryDkimPublic: oSecondaryDkimPublic,
                oDeliverytime: oDeliverytime,
                oDeliverWithin: oDeliverWithin,
                oDeliverytimeOptimizePeriod: oDeliverytimeOptimizePeriod,
                oTimeZoneLocalize: oTimeZoneLocalize,
                oTestmode: oTestmode,
                oTracking: oTracking,
                oTrackingClicks: oTrackingClicks,
                oTrackingOpens: oTrackingOpens,
                oRequireTls: oRequireTls,
                oSkipVerification: oSkipVerification,
                oSendingIp: oSendingIp,
                oSendingIpPool: oSendingIpPool,
                oTrackingPixelLocationTop: oTrackingPixelLocationTop,
                oArchiveTo: oArchiveTo,
                oSuppressHeaders: oSuppressHeaders,
                recipientVariables: recipientVariables,
                headers: headers,
                variables: variables,
                additional: additional
            )
        )
    }
}
