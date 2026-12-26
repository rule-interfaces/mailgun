import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Unsubscribes {
    public struct Import: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item.Unsubscribes {
    public var `import`: Mailgun.Path.V3.Item.Unsubscribes.Import { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Unsubscribes.Import {
    public func create(file: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.unsubscribes.`import`.create(domainName: self.domainName, MailgunContracts1.V3.Unsubscribes.Import.Request.Create(file: file))
    }
}
