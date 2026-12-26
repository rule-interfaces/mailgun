import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public struct SendingQueues: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public var sendingQueues: Mailgun.Path.V3.Domains.ItemStep2.SendingQueues { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.SendingQueues {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp { try await self.contract.v3.domains.sendingQueues.get(name: self.name) }
}
