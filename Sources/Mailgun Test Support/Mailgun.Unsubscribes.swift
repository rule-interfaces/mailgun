public import Mailgun

extension Mailgun.Unsubscribes {
    public static func holding(_ held: [Mailgun.Unsubscribe]) -> Self {
        Self(
            list: { input throws(Mailgun.Failure) in
                let count = max(0, input.page.limit ?? 100)
                return Mailgun.Page(items: Array(held.prefix(count)), paging: Mailgun.Paging())
            },
            retrieve: { input throws(Mailgun.Failure) in
                guard let found = held.first(where: { $0.address == input.address }) else {
                    throw .refused(Mailgun.Error(message: "Address not found in unsubscribes table"), .notFound)
                }
                return found
            },
            add: { input throws(Mailgun.Failure) in
                guard !input.unsubscribes.isEmpty else { throw .refused(Mailgun.Error(message: "No addresses given"), .badRequest) }
                return Mailgun.Acknowledgement(message: "\(input.unsubscribes.count) addresses have been added to the unsubscribes table")
            },
            delete: { input throws(Mailgun.Failure) in
                guard held.contains(where: { $0.address == input.address }) else {
                    throw .refused(Mailgun.Error(message: "Address not found in unsubscribes table"), .notFound)
                }
                return Mailgun.Acknowledgement(message: "Unsubscribe has been removed", address: input.address)
            },
            clear: { _ throws(Mailgun.Failure) in
                Mailgun.Acknowledgement(message: "Unsubscribes addresses for this domain have been removed")
            }
        )
    }
}
