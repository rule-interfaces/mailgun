public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Templates: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item {
    public var templates: Mailgun.Path.V3.Item.Templates { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Templates {
    public func get(
        page: MailgunContracts1.V3.Templates.Request.GetDomainNameQuery.Page? = nil,
        limit: Int64? = nil,
        p: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse {
        try await self.contract.v3.templates.get(domainName: self.domainName, MailgunContracts1.V3.Templates.Request.GetDomainNameQuery(page: page, limit: limit, p: p))
    }

    public func create(
        name: String,
        description: String? = nil,
        createdBy: String? = nil,
        template: String? = nil,
        tag: String? = nil,
        comment: String? = nil,
        headers: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse {
        try await self.contract.v3.templates.create(
            domainName: self.domainName,
            MailgunContracts1.V3.Templates.Request.Create(name: name, description: description, createdBy: createdBy, template: template, tag: tag, comment: comment, headers: headers)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.templates.delete(domainName: self.domainName) }
}
