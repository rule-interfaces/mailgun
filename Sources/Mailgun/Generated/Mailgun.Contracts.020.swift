import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep.Tag {
    public struct Devices: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep.Tag {
    public var devices: Mailgun.Path.V3.Domains.ItemStep.Tag.Devices { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.Domains.ItemStep.Tag.Devices {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatTypesResponse { try await self.contract.v3.domains.tag.devices.get(domain: self.domain) }
}
