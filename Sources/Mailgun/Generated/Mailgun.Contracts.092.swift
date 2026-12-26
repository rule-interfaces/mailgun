public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item {
    public struct Events: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Item {
    public var events: Mailgun.Path.V3.Item.Events { .init(contract: contract, domainName: domainName) }
}

extension Mailgun.Path.V3.Item.Events {
    public func get(
        begin: String? = nil,
        end: String? = nil,
        ascending: MailgunContracts1.V3.Events.Request.GetQuery.Ascending? = nil,
        limit: Int64? = nil,
        event: String? = nil,
        list: String? = nil,
        attachment: String? = nil,
        from: String? = nil,
        messageId: String? = nil,
        subject: String? = nil,
        to: String? = nil,
        size: String? = nil,
        recipient: String? = nil,
        recipients: String? = nil,
        tags: String? = nil,
        severity: MailgunContracts1.V3.Events.Request.GetQuery.Severity? = nil
    ) async throws(Mailgun.Failure) -> MailgunContracts1.V3.Events.Reply.Get {
        try await self.contract.v3.events.get(
            domainName: self.domainName,
            MailgunContracts1.V3.Events.Request.GetQuery(
                begin: begin,
                end: end,
                ascending: ascending,
                limit: limit,
                event: event,
                list: list,
                attachment: attachment,
                from: from,
                messageId: messageId,
                subject: subject,
                to: to,
                size: size,
                recipient: recipient,
                recipients: recipients,
                tags: tags,
                severity: severity
            )
        )
    }
}
