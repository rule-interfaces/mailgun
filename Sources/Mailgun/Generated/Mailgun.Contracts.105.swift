import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Value: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let value: String
    }
}

extension Mailgun.Path.V3.Item {
    public func value(_ value: String) -> Mailgun.Path.V3.Item.Value { .init(contract: contract, domainName: domainName, value: value) }
}

extension Mailgun.Path.V3.Item.Value {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookModelWhitelist { try await self.contract.v3.whitelists.get(domainName: self.domainName, value: self.value) }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiDeleteWhitelistRecordResponse {
        try await self.contract.v3.whitelists.delete(domainName: self.domainName, value: self.value)
    }
}
