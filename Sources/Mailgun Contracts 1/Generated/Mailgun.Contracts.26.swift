public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts1.V3.Ips.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc
            func update(_ request: MailgunContracts1.V3.Ips.Account.Settings.Request.Update) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Ips.Account.Settings: HTTP.Interface {}

extension MailgunContracts1.V3.Ips.Account.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/account/settings"
    }
}

extension MailgunContracts1.V3.Ips.Account.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/ips/account/settings"
        HTTP.Body.json(MailgunContracts1.V3.Ips.Account.Settings.Request.Update.self)
    }
}

extension MailgunContracts1.V3.Ips.Account.Settings {
    public enum Request {}
}

extension MailgunContracts1.V3.Ips.Account.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var extraDedicatedIps: MailgunContracts1.V3.Ips.Account.Settings.Request.Update.ExtraDedicatedIps

        public init(extraDedicatedIps: MailgunContracts1.V3.Ips.Account.Settings.Request.Update.ExtraDedicatedIps) {
            self.extraDedicatedIps = extraDedicatedIps
        }
    }
}

extension MailgunContracts1.V3.Ips.Account.Settings.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtraDedicatedIps: Hashable, Sendable, JSON.Coded {
        public var poolId: String?

        public init(poolId: String? = nil) {
            self.poolId = poolId
        }
    }
}
