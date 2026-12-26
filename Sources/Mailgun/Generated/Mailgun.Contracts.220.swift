public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Subaccount {
    public struct Features: Sendable {
        package let contract: MailgunContracts.API
        package let subaccountId: String
    }
}

extension Mailgun.Path.V5.Accounts.Subaccount {
    public var features: Mailgun.Path.V5.Accounts.Subaccount.Features { .init(contract: contract, subaccountId: subaccountId) }
}

extension Mailgun.Path.V5.Accounts.Subaccount.Features {
    public func replace(
        emailPreview: String? = nil,
        inboxPlacement: String? = nil,
        sending: String? = nil,
        validations: String? = nil,
        validationsBulk: String? = nil
    ) async throws(Mailgun.Failure) -> MailgunContracts2.V5.Accounts.Subaccounts.Features.Reply.Replace {
        try await self.contract.v5.accounts.subaccounts.features.replace(
            subaccountId: self.subaccountId,
            MailgunContracts2.V5.Accounts.Subaccounts.Features.Request.Replace(
                emailPreview: emailPreview,
                inboxPlacement: inboxPlacement,
                sending: sending,
                validations: validations,
                validationsBulk: validationsBulk
            )
        )
    }
}
