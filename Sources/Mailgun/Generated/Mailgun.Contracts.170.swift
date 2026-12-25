extension Mailgun {
    public struct Path: Sendable {
        let contract: Mailgun.API
        public var v3: Mailgun.Path.V3 { .init(contract: contract) }
        public var v4: Mailgun.Path.V4 { .init(contract: contract) }
        public var v1: Mailgun.Path.V1 { .init(contract: contract) }
        public var v5: Mailgun.Path.V5 { .init(contract: contract) }
        public var v2: Mailgun.Path.V2 { .init(contract: contract) }

        public init(_ api: Mailgun.API) { contract = api }
    }
}
