public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiTrackingSettings: Hashable, Sendable, JSON.Coded {
        public var open: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings.Open
        public var click: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings.Click
        public var unsubscribe: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings.Unsubscribe
        public var webScheme: String

        public init(
            open: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings.Open,
            click: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings.Click,
            unsubscribe: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings.Unsubscribe,
            webScheme: String
        ) {
            self.open = open
            self.click = click
            self.unsubscribe = unsubscribe
            self.webScheme = webScheme
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var placeAtTheTop: Bool

        public init(active: Bool, placeAtTheTop: Bool) {
            self.active = active
            self.placeAtTheTop = placeAtTheTop
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Click: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unsubscribe: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var htmlFooter: String
        public var textFooter: String

        public init(active: Bool, htmlFooter: String, textFooter: String) {
            self.active = active
            self.htmlFooter = htmlFooter
            self.textFooter = textFooter
        }
    }
}
