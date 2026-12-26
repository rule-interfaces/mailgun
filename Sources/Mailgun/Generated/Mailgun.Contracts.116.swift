import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep {
    public struct Tag: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep {
    public var tag: Mailgun.Path.V3.ItemStep.Tag { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Tag {
    public func get(tag: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutModelTagsTagItem {
        try await self.contract.v3.tag.get(domain: self.domain, MailgunContracts1.V3.Tag.Request.GetQuery(tag: tag))
    }

    public func replace(tag: String, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.tag.replace(domain: self.domain, MailgunContracts1.V3.Tag.Request.ReplaceQuery(tag: tag, description: description))
    }

    public func delete(tag: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.tag.delete(domain: self.domain, MailgunContracts1.V3.Tag.Request.DeleteQuery(tag: tag))
    }
}
