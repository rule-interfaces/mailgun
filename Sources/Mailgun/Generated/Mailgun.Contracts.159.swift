import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.DkimManagement.Domains.Item {
    public struct Rotation: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.DkimManagement.Domains.Item {
    public var rotation: Mailgun.Path.V1.DkimManagement.Domains.Item.Rotation { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V1.DkimManagement.Domains.Item.Rotation {
    public func replace(rotationEnabled: Bool, rotationInterval: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPendulumApiDomainResponse {
        try await self.contract.v1.dkimManagement.domains.rotation.replace(
            name: self.name,
            MailgunContracts2.V1.DkimManagement.Domains.Rotation.Request.Replace(rotationEnabled: rotationEnabled, rotationInterval: rotationInterval)
        )
    }
}
