import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Keys {
    public struct Public: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Keys {
    public var `public`: Mailgun.Path.V1.Keys.Public { .init(contract: contract) }
}

extension Mailgun.Path.V1.Keys.Public {
    public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysPublicKeyResp { try await self.contract.v1.keys.`public`.create() }
}
