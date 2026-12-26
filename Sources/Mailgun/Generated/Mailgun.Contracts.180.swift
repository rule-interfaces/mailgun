import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Thresholds {
    public struct Hits: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Thresholds {
    public var hits: Mailgun.Path.V1.Thresholds.Hits { .init(contract: contract) }
}

extension Mailgun.Path.V1.Thresholds.Hits {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiHitListResponse { try await self.contract.v1.thresholds.hits.get() }
}
