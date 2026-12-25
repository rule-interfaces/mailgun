public import Interface_Test_Support
public import Mailgun

extension Mailgun.API {
    public static func holding(
        sent: Interface::Interface.Recording<Mailgun.API.V3.Request.Messages> = .init(),
        unsubscribes: [Mailgun.Unsubscribe] = [],
        bounces: [Mailgun.Bounce] = [],
        complaints: [Mailgun.Complaint] = [],
        validations: [Mailgun.Validation] = []
    ) -> Self {
        var api = Self(answering: Interface::Interface.Unimplemented.Answer(report: { _ in }))
        api.holdMessages(sent)
        api.holdUnsubscribes(unsubscribes)
        api.holdBounces(bounces)
        api.holdComplaints(complaints)
        api.holdValidations(validations)
        return api
    }

    public static func served(_ api: Mailgun.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}

extension Mailgun.API {
    private mutating func holdMessages(_ sent: Interface::Interface.Recording<Mailgun.API.V3.Request.Messages>) {
        v3 = Mailgun.API.V3(
            messages: { input throws(Mailgun.Failure) in
                guard input.request.text != nil || input.request.html != nil else {
                    throw .refused(
                        Mailgun.Error(message: "Need at least one of 'text', 'html' or 'template' parameters specified"),
                        .badRequest
                    )
                }
                sent.record(input.request)
                return Mailgun.Queued(id: "<\(sent.calls.count)@\(input.domainName)>", message: "Queued. Thank you.")
            },
            messagesMime: { _ throws(Mailgun.Failure) in throw .unreachable },
            domains: v3.domains,
            ips: v3.ips,
            dynamicPools: v3.dynamicPools,
            ipPools: v3.ipPools,
            ipWarmups: v3.ipWarmups,
            envelopes: v3.envelopes,
            events: v3.events,
            tags: v3.tags,
            tag: v3.tag,
            stats: v3.stats,
            aggregates: v3.aggregates,
            unsubscribes: v3.unsubscribes,
            bounces: v3.bounces,
            complaints: v3.complaints,
            whitelists: v3.whitelists,
            routes: v3.routes,
            lists: v3.lists,
            templates: v3.templates,
            forwards: v3.forwards,
            address: v3.address
        )
    }

    private mutating func holdUnsubscribes(_ held: [Mailgun.Unsubscribe]) {
        v3.unsubscribes = Mailgun.API.V3.Unsubscribes(
            get: { input throws(Mailgun.Failure) in
                guard let found = held.first(where: { $0.address == input.address }) else { throw .missing("unsubscribes") }
                return found
            },
            delete: { input throws(Mailgun.Failure) in
                guard held.contains(where: { $0.address == input.address }) else { throw .missing("unsubscribes") }
                return Mailgun.Removal(message: "Unsubscribe has been removed", address: input.address)
            },
            list: { input throws(Mailgun.Failure) in
                Mailgun.UnsubscribePage(items: Array(held.prefix(Mailgun.limit(input.query.limit))), paging: Mailgun.Paging())
            },
            create: { input throws(Mailgun.Failure) in
                try Mailgun.added(input.request.count, to: "unsubscribes")
            },
            clear: { _ throws(Mailgun.Failure) in
                Mailgun.Acknowledgement(message: "Unsubscribes addresses for this domain have been removed")
            },
            import: v3.unsubscribes.import
        )
    }

    private mutating func holdBounces(_ held: [Mailgun.Bounce]) {
        v3.bounces = Mailgun.API.V3.Bounces(
            get: { input throws(Mailgun.Failure) in
                guard let found = held.first(where: { $0.address == input.address }) else { throw .missing("bounces") }
                return found
            },
            delete: { input throws(Mailgun.Failure) in
                guard held.contains(where: { $0.address == input.address }) else { throw .missing("bounces") }
                return Mailgun.Removal(message: "Bounce has been removed", address: input.address)
            },
            list: { input throws(Mailgun.Failure) in
                Mailgun.BouncePage(items: Array(held.prefix(Mailgun.limit(input.query.limit))), paging: Mailgun.Paging())
            },
            create: { input throws(Mailgun.Failure) in
                try Mailgun.added(input.request.count, to: "bounces")
            },
            clear: { _ throws(Mailgun.Failure) in
                Mailgun.Acknowledgement(message: "Bounces addresses for this domain have been removed")
            },
            import: v3.bounces.import
        )
    }

    private mutating func holdComplaints(_ held: [Mailgun.Complaint]) {
        v3.complaints = Mailgun.API.V3.Complaints(
            get: { input throws(Mailgun.Failure) in
                guard let found = held.first(where: { $0.address == input.address }) else { throw .missing("complaints") }
                return found
            },
            delete: { input throws(Mailgun.Failure) in
                guard held.contains(where: { $0.address == input.address }) else { throw .missing("complaints") }
                return Mailgun.Removal(message: "Complaint has been removed", address: input.address)
            },
            list: { input throws(Mailgun.Failure) in
                Mailgun.ComplaintPage(items: Array(held.prefix(Mailgun.limit(input.query.limit))), paging: Mailgun.Paging())
            },
            create: { input throws(Mailgun.Failure) in
                try Mailgun.added(input.request.count, to: "complaints")
            },
            clear: { _ throws(Mailgun.Failure) in
                Mailgun.Acknowledgement(message: "Complaints addresses for this domain have been removed")
            },
            import: v3.complaints.import
        )
    }

    private mutating func holdValidations(_ validations: [Mailgun.Validation]) {
        v4.address.validate = Mailgun.API.V4.Address.Validate(
            get: { input throws(Mailgun.Failure) in
                validations.first { $0.address == input.query.address }
                    ?? Mailgun.Validation(
                        address: input.query.address,
                        isDisposableAddress: false,
                        isRoleAddress: false,
                        reason: [],
                        result: "unknown",
                        risk: "unknown"
                    )
            },
            bulk: v4.address.validate.bulk,
            preview: v4.address.validate.preview,
            jobs: v4.address.validate.jobs
        )
    }
}

extension Mailgun.Failure: Interface::Interface.Unimplemented.Carrier {
    public static func unimplemented(_: Interface::Interface.Unimplemented.Error) -> Self { .unreachable }
}

extension Mailgun.Failure {
    fileprivate static func missing(_ table: String) -> Self {
        .refused(Mailgun.Error(message: "Address not found in \(table) table"), .notFound)
    }
}

extension Mailgun {
    fileprivate static func limit(_ asked: Int64?) -> Int { max(0, Int(asked ?? 100)) }

    fileprivate static func added(_ count: Int, to table: String) throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        guard count > 0 else { throw .refused(Mailgun.Error(message: "No addresses given"), .badRequest) }
        return Mailgun.Acknowledgement(message: "\(count) addresses have been added to the \(table) table")
    }
}
