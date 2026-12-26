public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts1.V3.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domain: Domain.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiDomainDippSpilloverDIPPSpilloverResponseDoc
            func update(name: String, _ request: MailgunContracts1.V3.Ips.Domain.Request.Update) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Ips.Domain: HTTP.Interface {}

extension MailgunContracts1.V3.Ips.Domain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/domain"
        \.name
    }
}

extension MailgunContracts1.V3.Ips.Domain.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/ips/domain"
        \.name
        HTTP.Body.json(MailgunContracts1.V3.Ips.Domain.Request.Update.self)
    }
}

extension MailgunContracts1.V3.Ips.Domain {
    public enum Request {}
}

extension MailgunContracts1.V3.Ips.Domain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var extraDedicatedIps: MailgunContracts1.V3.Ips.Domain.Request.Update.ExtraDedicatedIps

        public init(extraDedicatedIps: MailgunContracts1.V3.Ips.Domain.Request.Update.ExtraDedicatedIps) {
            self.extraDedicatedIps = extraDedicatedIps
        }
    }
}

extension MailgunContracts1.V3.Ips.Domain.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtraDedicatedIps: Hashable, Sendable, JSON.Coded {
        public var poolId: String?

        public init(poolId: String? = nil) {
            self.poolId = poolId
        }
    }
}
