import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var domains: MailgunContracts1.V3.Domains { get }
            var ips: MailgunContracts1.V3.Ips { get }
            var dynamicPools: MailgunContracts1.V3.DynamicPools { get }
            var ipPools: MailgunContracts1.V3.IpPools { get }
            var ipWarmups: MailgunContracts1.V3.IpWarmups { get }
            var envelopes: MailgunContracts1.V3.Envelopes { get }
            var events: MailgunContracts1.V3.Events { get }
            var tags: MailgunContracts1.V3.Tags { get }
            var tag: MailgunContracts1.V3.Tag { get }
            var stats: MailgunContracts1.V3.Stats { get }
            var aggregates: MailgunContracts1.V3.Aggregates { get }
            var unsubscribes: MailgunContracts1.V3.Unsubscribes { get }
            var bounces: MailgunContracts1.V3.Bounces { get }
            var complaints: MailgunContracts1.V3.Complaints { get }
            var whitelists: MailgunContracts1.V3.Whitelists { get }
            var routes: MailgunContracts1.V3.Routes { get }
            var lists: MailgunContracts1.V3.Lists { get }
            var templates: MailgunContracts1.V3.Templates { get }
            var forwards: MailgunContracts1.V3.Forwards { get }
            var address: MailgunContracts1.V3.Address { get }
            func messages(domainName: String, _ request: MailgunContracts1.V3.Request.Messages) async throws(Mailgun.Failure) -> Mailgun.Queued
            func messagesMime(domainName: String, _ request: MailgunContracts1.V3.Request.MessagesMime) async throws(Mailgun.Failure) -> Mailgun.Queued
        }
    }
}

extension MailgunContracts1.V3: HTTP.Interface {}

extension MailgunContracts1.V3.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/ip_warmups/{}")
        "v3"
        \.domainName
        "messages"
        HTTP.Body.multipart(MailgunContracts1.V3.Request.Messages.self)
    }
}

extension MailgunContracts1.V3.MessagesMime: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/ip_warmups/{}")
        "v3"
        \.domainName
        "messages.mime"
        HTTP.Body.multipart(MailgunContracts1.V3.Request.MessagesMime.self)
    }
}

extension MailgunContracts1.V3 {
    public enum Request {}
}

extension MailgunContracts1.V3.Request {
    public struct Messages: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var from: String
        public var to: [String]
        public var subject: String
        public var attachment: [HTTP.Body.Multipart.File]
        public var inline: [HTTP.Body.Multipart.File]
        public var cc: [String]?
        public var bcc: [String]?
        public var text: String?
        public var html: String?
        public var ampHtml: String?
        public var template: String?
        public var tVersion: String?
        public var tText: String?
        public var tVariables: String?
        public var oTag: [String]?
        public var oDkim: MailgunContracts1.V3.Request.Messages.Values.ODkim?
        public var oSecondaryDkim: String?
        public var oSecondaryDkimPublic: String?
        public var oDeliverytime: String?
        public var oDeliverWithin: String?
        public var oDeliverytimeOptimizePeriod: String?
        public var oTimeZoneLocalize: String?
        public var oTestmode: String?
        public var oTracking: MailgunContracts1.V3.Request.Messages.Values.OTracking?
        public var oTrackingClicks: MailgunContracts1.V3.Request.Messages.Values.OTrackingClicks?
        public var oTrackingOpens: MailgunContracts1.V3.Request.Messages.Values.OTrackingOpens?
        public var oRequireTls: MailgunContracts1.V3.Request.Messages.Values.ORequireTls?
        public var oSkipVerification: MailgunContracts1.V3.Request.Messages.Values.OSkipVerification?
        public var oSendingIp: String?
        public var oSendingIpPool: String?
        public var oTrackingPixelLocationTop: MailgunContracts1.V3.Request.Messages.Values.OTrackingPixelLocationTop?
        public var oArchiveTo: String?
        public var oSuppressHeaders: String?
        public var recipientVariables: String?
        public var headers: [String: String]
        public var variables: [String: String]
        public var additional: [String: String]

        public init(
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
        ) {
            self.from = from
            self.to = to
            self.subject = subject
            self.attachment = attachment
            self.inline = inline
            self.cc = cc
            self.bcc = bcc
            self.text = text
            self.html = html
            self.ampHtml = ampHtml
            self.template = template
            self.tVersion = tVersion
            self.tText = tText
            self.tVariables = tVariables
            self.oTag = oTag
            self.oDkim = oDkim
            self.oSecondaryDkim = oSecondaryDkim
            self.oSecondaryDkimPublic = oSecondaryDkimPublic
            self.oDeliverytime = oDeliverytime
            self.oDeliverWithin = oDeliverWithin
            self.oDeliverytimeOptimizePeriod = oDeliverytimeOptimizePeriod
            self.oTimeZoneLocalize = oTimeZoneLocalize
            self.oTestmode = oTestmode
            self.oTracking = oTracking
            self.oTrackingClicks = oTrackingClicks
            self.oTrackingOpens = oTrackingOpens
            self.oRequireTls = oRequireTls
            self.oSkipVerification = oSkipVerification
            self.oSendingIp = oSendingIp
            self.oSendingIpPool = oSendingIpPool
            self.oTrackingPixelLocationTop = oTrackingPixelLocationTop
            self.oArchiveTo = oArchiveTo
            self.oSuppressHeaders = oSuppressHeaders
            self.recipientVariables = recipientVariables
            self.headers = headers
            self.variables = variables
            self.additional = additional
        }
    }
}

extension MailgunContracts1.V3.Request {
    public struct MessagesMime: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var message: HTTP.Body.Multipart.File
        public var to: [String]
        public var template: String?
        public var tVersion: String?
        public var tText: String?
        public var tVariables: String?
        public var oTag: [String]?
        public var oDkim: MailgunContracts1.V3.Request.MessagesMime.Values.ODkim?
        public var oSecondaryDkim: String?
        public var oSecondaryDkimPublic: String?
        public var oDeliverytime: String?
        public var oDeliverWithin: String?
        public var oDeliverytimeOptimizePeriod: String?
        public var oTimeZoneLocalize: String?
        public var oTestmode: String?
        public var oTracking: MailgunContracts1.V3.Request.MessagesMime.Values.OTracking?
        public var oTrackingClicks: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingClicks?
        public var oTrackingOpens: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingOpens?
        public var oRequireTls: MailgunContracts1.V3.Request.MessagesMime.Values.ORequireTls?
        public var oSkipVerification: MailgunContracts1.V3.Request.MessagesMime.Values.OSkipVerification?
        public var oSendingIp: String?
        public var oSendingIpPool: String?
        public var oTrackingPixelLocationTop: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingPixelLocationTop?
        public var oArchiveTo: String?
        public var oSuppressHeaders: String?
        public var recipientVariables: String?
        public var headers: [String: String]
        public var variables: [String: String]
        public var additional: [String: String]

        public init(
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
        ) {
            self.message = message
            self.to = to
            self.template = template
            self.tVersion = tVersion
            self.tText = tText
            self.tVariables = tVariables
            self.oTag = oTag
            self.oDkim = oDkim
            self.oSecondaryDkim = oSecondaryDkim
            self.oSecondaryDkimPublic = oSecondaryDkimPublic
            self.oDeliverytime = oDeliverytime
            self.oDeliverWithin = oDeliverWithin
            self.oDeliverytimeOptimizePeriod = oDeliverytimeOptimizePeriod
            self.oTimeZoneLocalize = oTimeZoneLocalize
            self.oTestmode = oTestmode
            self.oTracking = oTracking
            self.oTrackingClicks = oTrackingClicks
            self.oTrackingOpens = oTrackingOpens
            self.oRequireTls = oRequireTls
            self.oSkipVerification = oSkipVerification
            self.oSendingIp = oSendingIp
            self.oSendingIpPool = oSendingIpPool
            self.oTrackingPixelLocationTop = oTrackingPixelLocationTop
            self.oArchiveTo = oArchiveTo
            self.oSuppressHeaders = oSuppressHeaders
            self.recipientVariables = recipientVariables
            self.headers = headers
            self.variables = variables
            self.additional = additional
        }
    }
}

extension MailgunContracts1.V3.Structure {
    public typealias Offered = Interface::Interface.Offer<
        Interface::Interface.Cons<MailgunContracts1.V3.Messages, Interface::Interface.Empty<MailgunContracts1.V3>>,
        Interface::Interface.Cons<
            MailgunContracts1.V3.Structure.domains,
            Interface::Interface.Cons<
                MailgunContracts1.V3.Structure.ips,
                Interface::Interface.Cons<
                    MailgunContracts1.V3.Structure.dynamicPools,
                    Interface::Interface.Cons<
                        MailgunContracts1.V3.Structure.ipPools,
                        Interface::Interface.Cons<
                            MailgunContracts1.V3.Structure.ipWarmups,
                            Interface::Interface.Cons<
                                MailgunContracts1.V3.Structure.envelopes,
                                Interface::Interface.Cons<
                                    MailgunContracts1.V3.Structure.events,
                                    Interface::Interface.Cons<
                                        MailgunContracts1.V3.Structure.tags,
                                        Interface::Interface.Cons<
                                            MailgunContracts1.V3.Structure.tag,
                                            Interface::Interface.Cons<
                                                MailgunContracts1.V3.Structure.stats,
                                                Interface::Interface.Cons<
                                                    MailgunContracts1.V3.Structure.aggregates,
                                                    Interface::Interface.Cons<
                                                        MailgunContracts1.V3.Structure.unsubscribes,
                                                        Interface::Interface.Cons<
                                                            MailgunContracts1.V3.Structure.bounces,
                                                            Interface::Interface.Cons<
                                                                MailgunContracts1.V3.Structure.complaints,
                                                                Interface::Interface.Cons<
                                                                    MailgunContracts1.V3.Structure.whitelists,
                                                                    Interface::Interface.Cons<
                                                                        MailgunContracts1.V3.Structure.routes,
                                                                        Interface::Interface.Cons<
                                                                            MailgunContracts1.V3.Structure.lists,
                                                                            Interface::Interface.Cons<
                                                                                MailgunContracts1.V3.Structure.templates,
                                                                                Interface::Interface.Cons<
                                                                                    MailgunContracts1.V3.Structure.forwards,
                                                                                    Interface::Interface.Cons<MailgunContracts1.V3.Structure.address, Interface::Interface.Empty<MailgunContracts1.V3>>
                                                                                >
                                                                            >
                                                                        >
                                                                    >
                                                                >
                                                            >
                                                        >
                                                    >
                                                >
                                            >
                                        >
                                    >
                                >
                            >
                        >
                    >
                >
            >
        >
    >
}

extension MailgunContracts1.V3.Request.Messages.Values.ODkim {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.Messages.Values.OTracking {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.Messages.Values.OTrackingClicks {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.Messages.Values.OTrackingOpens {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.Messages.Values.ORequireTls {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.Messages.Values.OSkipVerification {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.Messages.Values.OTrackingPixelLocationTop {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.Messages.Values {
    public enum ODkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.Messages.Values {
    public enum OTracking: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
        case htmlonly
    }
}

extension MailgunContracts1.V3.Request.Messages.Values {
    public enum OTrackingClicks: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
        case htmlonly
    }
}

extension MailgunContracts1.V3.Request.Messages.Values {
    public enum OTrackingOpens: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.Messages.Values {
    public enum ORequireTls: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.Messages.Values {
    public enum OSkipVerification: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.Messages.Values {
    public enum OTrackingPixelLocationTop: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
        case htmlonly
    }
}

extension MailgunContracts1.V3.Request.Messages {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            from: values.from,
            to: values.to,
            subject: values.subject,
            attachment: files["attachment"] ?? [],
            inline: files["inline"] ?? [],
            cc: values.cc,
            bcc: values.bcc,
            text: values.text,
            html: values.html,
            ampHtml: values.ampHtml,
            template: values.template,
            tVersion: values.tVersion,
            tText: values.tText,
            tVariables: values.tVariables,
            oTag: values.oTag,
            oDkim: values.oDkim,
            oSecondaryDkim: values.oSecondaryDkim,
            oSecondaryDkimPublic: values.oSecondaryDkimPublic,
            oDeliverytime: values.oDeliverytime,
            oDeliverWithin: values.oDeliverWithin,
            oDeliverytimeOptimizePeriod: values.oDeliverytimeOptimizePeriod,
            oTimeZoneLocalize: values.oTimeZoneLocalize,
            oTestmode: values.oTestmode,
            oTracking: values.oTracking,
            oTrackingClicks: values.oTrackingClicks,
            oTrackingOpens: values.oTrackingOpens,
            oRequireTls: values.oRequireTls,
            oSkipVerification: values.oSkipVerification,
            oSendingIp: values.oSendingIp,
            oSendingIpPool: values.oSendingIpPool,
            oTrackingPixelLocationTop: values.oTrackingPixelLocationTop,
            oArchiveTo: values.oArchiveTo,
            oSuppressHeaders: values.oSuppressHeaders,
            recipientVariables: values.recipientVariables,
            headers: values.headers,
            variables: values.variables,
            additional: values.additional
        )
    }

    public var values: Values {
        .init(
            from: from,
            to: to,
            subject: subject,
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
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !attachment.isEmpty { parts["attachment"] = attachment }
        if !inline.isEmpty { parts["inline"] = inline }
        return parts
    }

    public static var contentTypes: [String: String] { ["headers": "application/json", "variables": "application/json"] }
}

extension MailgunContracts1.V3.Request.Messages {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: [String]
        public var subject: String
        public var cc: [String]?
        public var bcc: [String]?
        public var text: String?
        public var html: String?
        @Named("amp-html")
        public var ampHtml: String?
        public var template: String?
        @Named("t:version")
        public var tVersion: String?
        @Named("t:text")
        public var tText: String?
        @Named("t:variables")
        public var tVariables: String?
        @Named("o:tag")
        public var oTag: [String]?
        @Named("o:dkim")
        public var oDkim: MailgunContracts1.V3.Request.Messages.Values.ODkim?
        @Named("o:secondary-dkim")
        public var oSecondaryDkim: String?
        @Named("o:secondary-dkim-public")
        public var oSecondaryDkimPublic: String?
        @Named("o:deliverytime")
        public var oDeliverytime: String?
        @Named("o:deliver-within")
        public var oDeliverWithin: String?
        @Named("o:deliverytime-optimize-period")
        public var oDeliverytimeOptimizePeriod: String?
        @Named("o:time-zone-localize")
        public var oTimeZoneLocalize: String?
        @Named("o:testmode")
        public var oTestmode: String?
        @Named("o:tracking")
        public var oTracking: MailgunContracts1.V3.Request.Messages.Values.OTracking?
        @Named("o:tracking-clicks")
        public var oTrackingClicks: MailgunContracts1.V3.Request.Messages.Values.OTrackingClicks?
        @Named("o:tracking-opens")
        public var oTrackingOpens: MailgunContracts1.V3.Request.Messages.Values.OTrackingOpens?
        @Named("o:require-tls")
        public var oRequireTls: MailgunContracts1.V3.Request.Messages.Values.ORequireTls?
        @Named("o:skip-verification")
        public var oSkipVerification: MailgunContracts1.V3.Request.Messages.Values.OSkipVerification?
        @Named("o:sending-ip")
        public var oSendingIp: String?
        @Named("o:sending-ip-pool")
        public var oSendingIpPool: String?
        @Named("o:tracking-pixel-location-top")
        public var oTrackingPixelLocationTop: MailgunContracts1.V3.Request.Messages.Values.OTrackingPixelLocationTop?
        @Named("o:archive-to")
        public var oArchiveTo: String?
        @Named("o:suppress-headers")
        public var oSuppressHeaders: String?
        @Named("recipient-variables")
        public var recipientVariables: String?
        @Prefixed("h:")
        public var headers: [String: String]
        @Prefixed("v:")
        public var variables: [String: String]
        @Remaining
        public var additional: [String: String]

        public init(
            from: String,
            to: [String],
            subject: String,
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
        ) {
            self.from = from
            self.to = to
            self.subject = subject
            self.cc = cc
            self.bcc = bcc
            self.text = text
            self.html = html
            self.ampHtml = ampHtml
            self.template = template
            self.tVersion = tVersion
            self.tText = tText
            self.tVariables = tVariables
            self.oTag = oTag
            self.oDkim = oDkim
            self.oSecondaryDkim = oSecondaryDkim
            self.oSecondaryDkimPublic = oSecondaryDkimPublic
            self.oDeliverytime = oDeliverytime
            self.oDeliverWithin = oDeliverWithin
            self.oDeliverytimeOptimizePeriod = oDeliverytimeOptimizePeriod
            self.oTimeZoneLocalize = oTimeZoneLocalize
            self.oTestmode = oTestmode
            self.oTracking = oTracking
            self.oTrackingClicks = oTrackingClicks
            self.oTrackingOpens = oTrackingOpens
            self.oRequireTls = oRequireTls
            self.oSkipVerification = oSkipVerification
            self.oSendingIp = oSendingIp
            self.oSendingIpPool = oSendingIpPool
            self.oTrackingPixelLocationTop = oTrackingPixelLocationTop
            self.oArchiveTo = oArchiveTo
            self.oSuppressHeaders = oSuppressHeaders
            self.recipientVariables = recipientVariables
            self.headers = headers
            self.variables = variables
            self.additional = additional
        }
    }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values.ODkim {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values.OTracking {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingClicks {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingOpens {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values.ORequireTls {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values.OSkipVerification {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingPixelLocationTop {
    public var description: String { rawValue }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values {
    public enum ODkim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values {
    public enum OTracking: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
        case htmlonly
    }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values {
    public enum OTrackingClicks: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
        case htmlonly
    }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values {
    public enum OTrackingOpens: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values {
    public enum ORequireTls: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values {
    public enum OSkipVerification: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
    }
}

extension MailgunContracts1.V3.Request.MessagesMime.Values {
    public enum OTrackingPixelLocationTop: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yes
        case no
        case `true`
        case `false`
        case htmlonly
    }
}

extension MailgunContracts1.V3.Request.MessagesMime {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let message = files["message"]?.first else { return nil }
        self.init(
            message: message,
            to: values.to,
            template: values.template,
            tVersion: values.tVersion,
            tText: values.tText,
            tVariables: values.tVariables,
            oTag: values.oTag,
            oDkim: values.oDkim,
            oSecondaryDkim: values.oSecondaryDkim,
            oSecondaryDkimPublic: values.oSecondaryDkimPublic,
            oDeliverytime: values.oDeliverytime,
            oDeliverWithin: values.oDeliverWithin,
            oDeliverytimeOptimizePeriod: values.oDeliverytimeOptimizePeriod,
            oTimeZoneLocalize: values.oTimeZoneLocalize,
            oTestmode: values.oTestmode,
            oTracking: values.oTracking,
            oTrackingClicks: values.oTrackingClicks,
            oTrackingOpens: values.oTrackingOpens,
            oRequireTls: values.oRequireTls,
            oSkipVerification: values.oSkipVerification,
            oSendingIp: values.oSendingIp,
            oSendingIpPool: values.oSendingIpPool,
            oTrackingPixelLocationTop: values.oTrackingPixelLocationTop,
            oArchiveTo: values.oArchiveTo,
            oSuppressHeaders: values.oSuppressHeaders,
            recipientVariables: values.recipientVariables,
            headers: values.headers,
            variables: values.variables,
            additional: values.additional
        )
    }

    public var values: Values {
        .init(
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
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["message"] = [message]
        return parts
    }

    public static var contentTypes: [String: String] { ["headers": "application/json", "variables": "application/json"] }
}

extension MailgunContracts1.V3.Request.MessagesMime {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var to: [String]
        public var template: String?
        @Named("t:version")
        public var tVersion: String?
        @Named("t:text")
        public var tText: String?
        @Named("t:variables")
        public var tVariables: String?
        @Named("o:tag")
        public var oTag: [String]?
        @Named("o:dkim")
        public var oDkim: MailgunContracts1.V3.Request.MessagesMime.Values.ODkim?
        @Named("o:secondary-dkim")
        public var oSecondaryDkim: String?
        @Named("o:secondary-dkim-public")
        public var oSecondaryDkimPublic: String?
        @Named("o:deliverytime")
        public var oDeliverytime: String?
        @Named("o:deliver-within")
        public var oDeliverWithin: String?
        @Named("o:deliverytime-optimize-period")
        public var oDeliverytimeOptimizePeriod: String?
        @Named("o:time-zone-localize")
        public var oTimeZoneLocalize: String?
        @Named("o:testmode")
        public var oTestmode: String?
        @Named("o:tracking")
        public var oTracking: MailgunContracts1.V3.Request.MessagesMime.Values.OTracking?
        @Named("o:tracking-clicks")
        public var oTrackingClicks: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingClicks?
        @Named("o:tracking-opens")
        public var oTrackingOpens: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingOpens?
        @Named("o:require-tls")
        public var oRequireTls: MailgunContracts1.V3.Request.MessagesMime.Values.ORequireTls?
        @Named("o:skip-verification")
        public var oSkipVerification: MailgunContracts1.V3.Request.MessagesMime.Values.OSkipVerification?
        @Named("o:sending-ip")
        public var oSendingIp: String?
        @Named("o:sending-ip-pool")
        public var oSendingIpPool: String?
        @Named("o:tracking-pixel-location-top")
        public var oTrackingPixelLocationTop: MailgunContracts1.V3.Request.MessagesMime.Values.OTrackingPixelLocationTop?
        @Named("o:archive-to")
        public var oArchiveTo: String?
        @Named("o:suppress-headers")
        public var oSuppressHeaders: String?
        @Named("recipient-variables")
        public var recipientVariables: String?
        @Prefixed("h:")
        public var headers: [String: String]
        @Prefixed("v:")
        public var variables: [String: String]
        @Remaining
        public var additional: [String: String]

        public init(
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
        ) {
            self.to = to
            self.template = template
            self.tVersion = tVersion
            self.tText = tText
            self.tVariables = tVariables
            self.oTag = oTag
            self.oDkim = oDkim
            self.oSecondaryDkim = oSecondaryDkim
            self.oSecondaryDkimPublic = oSecondaryDkimPublic
            self.oDeliverytime = oDeliverytime
            self.oDeliverWithin = oDeliverWithin
            self.oDeliverytimeOptimizePeriod = oDeliverytimeOptimizePeriod
            self.oTimeZoneLocalize = oTimeZoneLocalize
            self.oTestmode = oTestmode
            self.oTracking = oTracking
            self.oTrackingClicks = oTrackingClicks
            self.oTrackingOpens = oTrackingOpens
            self.oRequireTls = oRequireTls
            self.oSkipVerification = oSkipVerification
            self.oSendingIp = oSendingIp
            self.oSendingIpPool = oSendingIpPool
            self.oTrackingPixelLocationTop = oTrackingPixelLocationTop
            self.oArchiveTo = oArchiveTo
            self.oSuppressHeaders = oSuppressHeaders
            self.recipientVariables = recipientVariables
            self.headers = headers
            self.variables = variables
            self.additional = additional
        }
    }
}
