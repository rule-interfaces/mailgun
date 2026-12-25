public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V3.Ips.Account {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc
            func update(_ request: Mailgun.API.V3.Ips.Account.Settings.Request.Update) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V3.Ips.Account.Settings: HTTP.Interface {}

extension Mailgun.API.V3.Ips.Account.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/account/settings"
    }
}

extension Mailgun.API.V3.Ips.Account.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/ips/account/settings"
        HTTP.Body.json(Mailgun.API.V3.Ips.Account.Settings.Request.Update.self)
    }
}

extension Mailgun.API.V3.Ips.Account.Settings {
    public enum Request {}
}

extension Mailgun.API.V3.Ips.Account.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var extraDedicatedIps: Mailgun.API.V3.Ips.Account.Settings.Request.Update.ExtraDedicatedIps

        public init(extraDedicatedIps: Mailgun.API.V3.Ips.Account.Settings.Request.Update.ExtraDedicatedIps) {
            self.extraDedicatedIps = extraDedicatedIps
        }
    }
}

extension Mailgun.API.V3.Ips.Account.Settings.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtraDedicatedIps: Hashable, Sendable, JSON.Coded {
        public var poolId: String?

        public init(poolId: String? = nil) {
            self.poolId = poolId
        }
    }
}
