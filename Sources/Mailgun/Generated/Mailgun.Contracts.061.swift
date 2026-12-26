import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct IpWarmups: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var ipWarmups: Mailgun.Path.V3.IpWarmups { .init(contract: contract) }
}

extension Mailgun.Path.V3.IpWarmups {
    public func get(page: String? = nil, limit: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.ipWarmups.get(MailgunContracts1.V3.IpWarmups.Request.GetQuery(page: page, limit: limit))
    }
}
