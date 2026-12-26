import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.DynamicPools {
    public struct History: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.DynamicPools {
    public var history: Mailgun.Path.V1.DynamicPools.History { .init(contract: contract) }
}

extension Mailgun.Path.V1.DynamicPools.History {
    public func get(
        limit: Int64? = nil,
        includeSubaccounts: Bool? = nil,
        domain: String? = nil,
        before: String? = nil,
        after: String? = nil,
        movedTo: String? = nil,
        movedFrom: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchApiListHistoryResponse {
        try await self.contract.v1.dynamicPools.history.get(
            MailgunContracts2.V1.DynamicPools.History.Request.GetQuery(
                limit: limit,
                includeSubaccounts: includeSubaccounts,
                domain: domain,
                before: before,
                after: after,
                movedTo: movedTo,
                movedFrom: movedFrom
            )
        )
    }
}
