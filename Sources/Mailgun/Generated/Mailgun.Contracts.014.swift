import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.Item {
    public struct StorageKey: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let storageKey: String
    }
}

extension Mailgun.Path.V3.Domains.Item {
    public func storageKey(_ storageKey: String) -> Mailgun.Path.V3.Domains.Item.StorageKey { .init(contract: contract, domainName: domainName, storageKey: storageKey) }
}

extension Mailgun.Path.V3.Domains.Item.StorageKey {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunInfluxHttpapiGetMessageResponseBasicExample {
        try await self.contract.v3.domains.messages.get(domainName: self.domainName, storageKey: self.storageKey)
    }

    public func update(to: String) async throws(Mailgun.Failure) -> Mailgun.Queued {
        try await self.contract.v3.domains.messages.update(domainName: self.domainName, storageKey: self.storageKey, MailgunContracts1.V3.Domains.Messages.Request.Update(to: to))
    }
}
