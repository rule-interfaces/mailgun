import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventResponse: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var id: String?
        public var event: Mailgun.EventResponse.Event?
        public var timestamp: Double?
        @Named("log-level")
        public var logLevel: Mailgun.EventResponse.LogLevel?
        public var flags: Mailgun.EventResponse.Flags?
        public var reject: Mailgun.EventResponse.Reject?
        public var message: Mailgun.MessageObject?
        public var tags: [String]?
        @Named("user-variables")
        public var userVariables: JSON?
        public var storage: Mailgun.EventResponse.Storage?
        public var geolocation: Mailgun.EventResponse.Geolocation?
        @Named("client-info")
        public var clientInfo: Mailgun.EventResponse.ClientInfo?
        public var ip: String?
        @Named("delivery-status")
        public var deliveryStatus: Mailgun.DeliveryStatusObject?
        public var batch: Mailgun.EventResponse.Batch?
        public var severity: Mailgun.EventResponse.Severity?
        @Named("recipient-domain")
        public var recipientDomain: String?
        @Named("recipient-provider")
        public var recipientProvider: String?
        public var template: Mailgun.EventResponse.Template?
        public var envelope: Mailgun.EnvelopeObject?

        public init(
            method: String? = nil,
            id: String? = nil,
            event: Mailgun.EventResponse.Event? = nil,
            timestamp: Double? = nil,
            logLevel: Mailgun.EventResponse.LogLevel? = nil,
            flags: Mailgun.EventResponse.Flags? = nil,
            reject: Mailgun.EventResponse.Reject? = nil,
            message: Mailgun.MessageObject? = nil,
            tags: [String]? = nil,
            userVariables: JSON? = nil,
            storage: Mailgun.EventResponse.Storage? = nil,
            geolocation: Mailgun.EventResponse.Geolocation? = nil,
            clientInfo: Mailgun.EventResponse.ClientInfo? = nil,
            ip: String? = nil,
            deliveryStatus: Mailgun.DeliveryStatusObject? = nil,
            batch: Mailgun.EventResponse.Batch? = nil,
            severity: Mailgun.EventResponse.Severity? = nil,
            recipientDomain: String? = nil,
            recipientProvider: String? = nil,
            template: Mailgun.EventResponse.Template? = nil,
            envelope: Mailgun.EnvelopeObject? = nil
        ) {
            self.method = method
            self.id = id
            self.event = event
            self.timestamp = timestamp
            self.logLevel = logLevel
            self.flags = flags
            self.reject = reject
            self.message = message
            self.tags = tags
            self.userVariables = userVariables
            self.storage = storage
            self.geolocation = geolocation
            self.clientInfo = clientInfo
            self.ip = ip
            self.deliveryStatus = deliveryStatus
            self.batch = batch
            self.severity = severity
            self.recipientDomain = recipientDomain
            self.recipientProvider = recipientProvider
            self.template = template
            self.envelope = envelope
        }
    }
}

extension Mailgun.EventResponse.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "delivered": .delivered
            case "failed": .failed
            case "rejected": .rejected
            case "clicked": .clicked
            case "opened": .opened
            case "unsubscribed": .unsubscribed
            case "stored": .stored
            case "complained": .complained
            case "email_validation": .emailValidation
            case "list_member_uploaded": .listMemberUploaded
            case "list_member_upload_error": .listMemberUploadError
            case "list_uploaded": .listUploaded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .delivered: "delivered"
        case .failed: "failed"
        case .rejected: "rejected"
        case .clicked: "clicked"
        case .opened: "opened"
        case .unsubscribed: "unsubscribed"
        case .stored: "stored"
        case .complained: "complained"
        case .emailValidation: "email_validation"
        case .listMemberUploaded: "list_member_uploaded"
        case .listMemberUploadError: "list_member_upload_error"
        case .listUploaded: "list_uploaded"
        case .other(let value): value
        }
    }
}

extension Mailgun.EventResponse.LogLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "warn": .warn
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Mailgun.EventResponse.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "temporary": .temporary
            case "permanent": .permanent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .temporary: "temporary"
        case .permanent: "permanent"
        case .other(let value): value
        }
    }
}

extension Mailgun.EventResponse {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case delivered
        case failed
        case rejected
        case clicked
        case opened
        case unsubscribed
        case stored
        case complained
        case emailValidation
        case listMemberUploaded
        case listMemberUploadError
        case listUploaded
        case other(String)
    }
}

extension Mailgun.EventResponse {
    public enum LogLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension Mailgun.EventResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flags: Hashable, Sendable, JSON.Coded {
        @Named("is-authenticated")
        public var isAuthenticated: Bool?
        @Named("is-routed")
        public var isRouted: Bool?
        @Named("is-amp")
        public var isAmp: Bool?
        @Named("is-encrypted")
        public var isEncrypted: Bool?
        @Named("is-test-mode")
        public var isTestMode: Bool?

        public init(isAuthenticated: Bool? = nil, isRouted: Bool? = nil, isAmp: Bool? = nil, isEncrypted: Bool? = nil, isTestMode: Bool? = nil) {
            self.isAuthenticated = isAuthenticated
            self.isRouted = isRouted
            self.isAmp = isAmp
            self.isEncrypted = isEncrypted
            self.isTestMode = isTestMode
        }
    }
}

extension Mailgun.EventResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reject: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        public var description: String?

        public init(reason: String? = nil, description: String? = nil) {
            self.reason = reason
            self.description = description
        }
    }
}

extension Mailgun.EventResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Storage: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var url: String?
        public var region: String?

        public init(key: String? = nil, url: String? = nil, region: String? = nil) {
            self.key = key
            self.url = url
            self.region = region
        }
    }
}

extension Mailgun.EventResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geolocation: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var region: String?
        public var city: String?

        public init(country: String? = nil, region: String? = nil, city: String? = nil) {
            self.country = country
            self.region = region
            self.city = city
        }
    }
}

extension Mailgun.EventResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientInfo: Hashable, Sendable, JSON.Coded {
        @Named("client-type")
        public var clientType: String?
        @Named("client-os")
        public var clientOs: String?
        @Named("device-type")
        public var deviceType: String?
        @Named("client-name")
        public var clientName: String?
        @Named("user-agent")
        public var userAgent: String?

        public init(clientType: String? = nil, clientOs: String? = nil, deviceType: String? = nil, clientName: String? = nil, userAgent: String? = nil) {
            self.clientType = clientType
            self.clientOs = clientOs
            self.deviceType = deviceType
            self.clientName = clientName
            self.userAgent = userAgent
        }
    }
}

extension Mailgun.EventResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Mailgun.EventResponse {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case temporary
        case permanent
        case other(String)
    }
}

extension Mailgun.EventResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var version: String?
        @Named("is-text")
        public var isText: String?

        public init(name: String? = nil, version: String? = nil, isText: String? = nil) {
            self.name = name
            self.version = version
            self.isText = isText
        }
    }
}
