public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct List: Sendable {
        package let contract: MailgunContracts.API
        package let listId: String
    }
}

extension Mailgun.Path.V3 {
    public func list(_ listId: String) -> Mailgun.Path.V3.List { .init(contract: contract, listId: listId) }
}
