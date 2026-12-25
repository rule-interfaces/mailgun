public import JSON

extension Mailgun.Path {
    public struct V2: Sendable {
        let contract: Mailgun.API
        public var x509: Mailgun.Path.V2.X509 { .init(contract: contract) }
        public var thresholds: Mailgun.Path.V2.Thresholds { .init(contract: contract) }
        public var ipWhitelist: Mailgun.Path.V2.IpWhitelist { .init(contract: contract) }
        public var bounceClassification: Mailgun.Path.V2.BounceClassification { .init(contract: contract) }
        public func domain(_ domain: String) -> Mailgun.Path.V2.Domain { .init(contract: contract, domain: domain) }

        public struct X509: Sendable {
            let contract: Mailgun.API
        }

        public struct Thresholds: Sendable {
            let contract: Mailgun.API
            public var limits: Mailgun.Path.V2.Thresholds.Limits { .init(contract: contract) }
            public var limitsPrimary: Mailgun.Path.V2.Thresholds.LimitsPrimary { .init(contract: contract) }
            public func metric(_ metric: String) -> Mailgun.Path.V2.Thresholds.Metric { .init(contract: contract, metric: metric) }

            public struct Limits: Sendable {
                let contract: Mailgun.API
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalApiListTrackerListResponse { try await self.contract.v2.thresholds.limits.get() }
                public func create(metric: String, limit: String, subaccountId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker {
                    try await self.contract.v2.thresholds.limits.create(Mailgun.API.V2.Thresholds.Limits.Request.Create(metric: metric, limit: limit, subaccountId: subaccountId))
                }
            }

            public struct LimitsPrimary: Sendable {
                let contract: Mailgun.API
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker { try await self.contract.v2.thresholds.limitsPrimary.get() }
                public func create(
                    alertChannels: [Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Create.AlertChannels],
                    warningPercOne: Int64? = nil,
                    warningPercTwo: Int64? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker {
                    try await self.contract.v2.thresholds.limitsPrimary.create(
                        Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Create(alertChannels: alertChannels, warningPercOne: warningPercOne, warningPercTwo: warningPercTwo)
                    )
                }
                public func replace(
                    alertChannels: [Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Replace.AlertChannels],
                    warningPercOne: Int64? = nil,
                    warningPercTwo: Int64? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelCheckersChecker {
                    try await self.contract.v2.thresholds.limitsPrimary.replace(
                        Mailgun.API.V2.Thresholds.LimitsPrimary.Request.Replace(alertChannels: alertChannels, warningPercOne: warningPercOne, warningPercTwo: warningPercTwo)
                    )
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v2.thresholds.limitsPrimary.delete() }
            }

            public struct Metric: Sendable {
                let contract: Mailgun.API
                let metric: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsInternalModelLimittrackerTracker {
                    try await self.contract.v2.thresholds.limits.get(metric: self.metric)
                }
                public func replace(metric: String, limit: String, subaccountId: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v2.thresholds.limits.replace(
                        metric: self.metric,
                        Mailgun.API.V2.Thresholds.Limits.Request.Replace(metric: metric, limit: limit, subaccountId: subaccountId)
                    )
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v2.thresholds.limits.delete(metric: self.metric) }
            }
        }

        public struct IpWhitelist: Sendable {
            let contract: Mailgun.API
            public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp { try await self.contract.v2.ipWhitelist.get() }
            public func create(address: String, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp {
                try await self.contract.v2.ipWhitelist.create(Mailgun.API.V2.IpWhitelist.Request.Create(address: address, description: description))
            }
            public func replace(address: String, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp {
                try await self.contract.v2.ipWhitelist.replace(Mailgun.API.V2.IpWhitelist.Request.Replace(address: address, description: description))
            }
            public func delete(address: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusWhitelistV2WhitelistResp {
                try await self.contract.v2.ipWhitelist.delete(Mailgun.API.V2.IpWhitelist.Request.DeleteQuery(address: address))
            }
        }

        public struct BounceClassification: Sendable {
            let contract: Mailgun.API
            public var metrics: Mailgun.Path.V2.BounceClassification.Metrics { .init(contract: contract) }

            public struct Metrics: Sendable {
                let contract: Mailgun.API
                public func create(
                    start: JSON? = nil,
                    end: JSON? = nil,
                    resolution: String? = nil,
                    duration: String? = nil,
                    dimensions: [Mailgun.API.V2.BounceClassification.Metrics.Request.Create.Dimensions]? = nil,
                    metrics: [String]? = nil,
                    filter: Mailgun.API.V2.BounceClassification.Metrics.Request.Create.Filter? = nil,
                    includeSubaccounts: Bool? = nil,
                    pagination: Mailgun.API.V2.BounceClassification.Metrics.Request.Create.Pagination? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBounceClassificationInternalApiMetricsResponse {
                    try await self.contract.v2.bounceClassification.metrics.create(
                        Mailgun.API.V2.BounceClassification.Metrics.Request.Create(
                            start: start,
                            end: end,
                            resolution: resolution,
                            duration: duration,
                            dimensions: dimensions,
                            metrics: metrics,
                            filter: filter,
                            includeSubaccounts: includeSubaccounts,
                            pagination: pagination
                        )
                    )
                }
            }
        }

        public struct Domain: Sendable {
            let contract: Mailgun.API
            let domain: String
            public var status: Mailgun.Path.V2.Domain.Status { .init(contract: contract, domain: domain) }
            public func update() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiGenerateResponse { try await self.contract.v2.x509.update(domain: self.domain) }
            public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiGenerateResponse { try await self.contract.v2.x509.replace(domain: self.domain) }

            public struct Status: Sendable {
                let contract: Mailgun.API
                let domain: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiStatusResponse { try await self.contract.v2.x509.status.get(domain: self.domain) }
            }
        }
    }
}
