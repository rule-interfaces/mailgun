import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips.Request {
    public struct New: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips.Request {
    public var new: Mailgun.Path.V3.Ips.Request.New { .init(contract: contract) }
}

extension Mailgun.Path.V3.Ips.Request.New {
    public func get() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ips.request.new.get() }

    public func create() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ips.request.new.create() }
}
