public import Mailgun

extension Mailgun.Bounces {
    public static func holding(_ held: [Mailgun.Bounce]) -> Self {
        Self(
            list: { input throws(Mailgun.Failure) in
                let count = max(0, input.page.limit ?? 100)
                return Mailgun.Page(items: Array(held.prefix(count)), paging: Mailgun.Paging())
            },
            retrieve: { input throws(Mailgun.Failure) in
                guard let found = held.first(where: { $0.address == input.address }) else {
                    throw .refused(Mailgun.Error(message: "Address not found in bounces table"), .notFound)
                }
                return found
            },
            add: { input throws(Mailgun.Failure) in
                guard !input.bounces.isEmpty else { throw .refused(Mailgun.Error(message: "No addresses given"), .badRequest) }
                return Mailgun.Acknowledgement(message: "\(input.bounces.count) addresses have been added to the bounces table")
            },
            delete: { input throws(Mailgun.Failure) in
                guard held.contains(where: { $0.address == input.address }) else {
                    throw .refused(Mailgun.Error(message: "Address not found in bounces table"), .notFound)
                }
                return Mailgun.Acknowledgement(message: "Bounce has been removed", address: input.address)
            },
            clear: { _ throws(Mailgun.Failure) in
                Mailgun.Acknowledgement(message: "Bounces addresses for this domain have been removed")
            }
        )
    }
}
