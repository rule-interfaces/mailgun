import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Bounces {
    public struct Import: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item.Bounces {
    public var `import`: Mailgun.Path.V3.Item.Bounces.Import { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Bounces.Import {
    public func create(file: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.bounces.`import`.create(domainName: self.domainName, MailgunContracts1.V3.Bounces.Import.Request.Create(file: file))
    }
}
