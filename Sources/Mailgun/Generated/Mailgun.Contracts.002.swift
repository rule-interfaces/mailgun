public import Mailgun_Types

extension Mailgun {
    public struct Path: Sendable {
        package let contract: MailgunContracts.API

        public init(_ api: MailgunContracts.API) { contract = api }
    }
}
