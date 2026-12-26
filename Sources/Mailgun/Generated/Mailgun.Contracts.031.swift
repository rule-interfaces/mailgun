import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public struct DkimSelector: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public var dkimSelector: Mailgun.Path.V3.Domains.ItemStep2.DkimSelector { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.DkimSelector {
    public func replace(dkimSelector: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.domains.dkimSelector.replace(name: self.name, MailgunContracts1.V3.Domains.DkimSelector.Request.Replace(dkimSelector: dkimSelector))
    }
}
