public import JSON

extension Mailgun.Path {
    public struct V1: Sendable {
        let contract: Mailgun.API
        public var dkim: Mailgun.Path.V1.Dkim { .init(contract: contract) }
        public var webhooks: Mailgun.Path.V1.Webhooks { .init(contract: contract) }
        public var dkimManagement: Mailgun.Path.V1.DkimManagement { .init(contract: contract) }
        public var dynamicPools: Mailgun.Path.V1.DynamicPools { .init(contract: contract) }
        public var analytics: Mailgun.Path.V1.Analytics { .init(contract: contract) }
        public var thresholds: Mailgun.Path.V1.Thresholds { .init(contract: contract) }
        public var alerts: Mailgun.Path.V1.Alerts { .init(contract: contract) }
        public var keys: Mailgun.Path.V1.Keys { .init(contract: contract) }
        public func webhook(_ webhookId: String) -> Mailgun.Path.V1.Webhook { .init(contract: contract, webhookId: webhookId) }
        public func key(_ keyId: String) -> Mailgun.Path.V1.Key { .init(contract: contract, keyId: keyId) }

        public struct Dkim: Sendable {
            let contract: Mailgun.API
            public var keys: Mailgun.Path.V1.Dkim.Keys { .init(contract: contract) }

            public struct Keys: Sendable {
                let contract: Mailgun.API
                public func get(
                    page: String,
                    limit: Int64,
                    signingDomain: String? = nil,
                    selector: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiDomainKeyListResponse {
                    try await self.contract.v1.dkim.keys.get(Mailgun.API.V1.Dkim.Keys.Request.Get(page: page, limit: limit, signingDomain: signingDomain, selector: selector))
                }
                public func create(
                    signingDomain: String,
                    selector: String,
                    bits: Int64? = nil,
                    pem: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiDomainKeyResponse {
                    try await self.contract.v1.dkim.keys.create(Mailgun.API.V1.Dkim.Keys.Request.Create(signingDomain: signingDomain, selector: selector, bits: bits, pem: pem))
                }
                public func delete(signingDomain: String, selector: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v1.dkim.keys.delete(Mailgun.API.V1.Dkim.Keys.Request.DeleteQuery(signingDomain: signingDomain, selector: selector))
                }
            }
        }

        public struct Webhooks: Sendable {
            let contract: Mailgun.API
            public func get(webhookIds: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhooksResp {
                try await self.contract.v1.webhooks.get(Mailgun.API.V1.Webhooks.Request.GetQueryQuery(webhookIds: webhookIds))
            }
            public func create(
                eventTypes: Mailgun.API.V1.Webhooks.Request.Create.Values.EventTypes,
                url: String,
                description: String? = nil,
                excludeSubaccounts: Bool? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateAccountLevelWebhookResp {
                try await self.contract.v1.webhooks.create(Mailgun.API.V1.Webhooks.Request.Create(eventTypes: eventTypes, url: url, description: description, excludeSubaccounts: excludeSubaccounts))
            }
            public func delete(webhookIds: String? = nil, all: Bool? = nil) async throws(Mailgun.Failure) {
                try await self.contract.v1.webhooks.delete(Mailgun.API.V1.Webhooks.Request.DeleteQueryQuery(webhookIds: webhookIds, all: all))
            }
        }

        public struct DkimManagement: Sendable {
            let contract: Mailgun.API
            public var domains: Mailgun.Path.V1.DkimManagement.Domains { .init(contract: contract) }

            public struct Domains: Sendable {
                let contract: Mailgun.API
                public func callAsFunction(_ name: String) -> Mailgun.Path.V1.DkimManagement.Domains.Item { .init(contract: contract, name: name) }

                public struct Item: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public var rotation: Mailgun.Path.V1.DkimManagement.Domains.Item.Rotation { .init(contract: contract, name: name) }
                    public func rotate() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.dkimManagement.domains.rotate(name: self.name) }

                    public struct Rotation: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func replace(rotationEnabled: Bool, rotationInterval: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPendulumApiDomainResponse {
                            try await self.contract.v1.dkimManagement.domains.rotation.replace(
                                name: self.name,
                                Mailgun.API.V1.DkimManagement.Domains.Rotation.Request.Replace(rotationEnabled: rotationEnabled, rotationInterval: rotationInterval)
                            )
                        }
                    }
                }
            }
        }

        public struct DynamicPools: Sendable {
            let contract: Mailgun.API
            public var domains: Mailgun.Path.V1.DynamicPools.Domains { .init(contract: contract) }
            public var history: Mailgun.Path.V1.DynamicPools.History { .init(contract: contract) }

            public struct Domains: Sendable {
                let contract: Mailgun.API
                public func callAsFunction(_ name: String) -> Mailgun.Path.V1.DynamicPools.Domains.Item { .init(contract: contract, name: name) }
                public func get(
                    limit: Int64? = nil,
                    account: String? = nil,
                    pool: String? = nil,
                    sortBy: Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery.SortBy? = nil,
                    sortOrder: Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery.SortOrder? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchApiDomainListResponse {
                    try await self.contract.v1.dynamicPools.domains.get(
                        Mailgun.API.V1.DynamicPools.Domains.Request.GetQuery(limit: limit, account: account, pool: pool, sortBy: sortBy, sortOrder: sortOrder)
                    )
                }

                public struct Item: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public var preview: Mailgun.Path.V1.DynamicPools.Domains.Item.Preview { .init(contract: contract, name: name) }
                    public var history: Mailgun.Path.V1.DynamicPools.Domains.Item.History { .init(contract: contract, name: name) }
                    public var override: Mailgun.Path.V1.DynamicPools.Domains.Item.Override { .init(contract: contract, name: name) }

                    public struct Preview: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func get() async throws(Mailgun.Failure) -> [String: JSON] { try await self.contract.v1.dynamicPools.domains.preview.get(name: self.name) }
                    }

                    public struct History: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchModelHistoryRecord {
                            try await self.contract.v1.dynamicPools.domains.history.get(name: self.name)
                        }
                    }

                    public struct Override: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func replace(pool: String) async throws(Mailgun.Failure) -> [String: JSON] {
                            try await self.contract.v1.dynamicPools.domains.override.replace(name: self.name, Mailgun.API.V1.DynamicPools.Domains.Override.Request.Replace(pool: pool))
                        }
                        public func delete() async throws(Mailgun.Failure) -> [String: JSON] { try await self.contract.v1.dynamicPools.domains.override.delete(name: self.name) }
                    }
                }
            }

            public struct History: Sendable {
                let contract: Mailgun.API
                public func get(
                    limit: Int64? = nil,
                    includeSubaccounts: Bool? = nil,
                    domain: String? = nil,
                    before: String? = nil,
                    after: String? = nil,
                    movedTo: String? = nil,
                    movedFrom: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchApiListHistoryResponse {
                    try await self.contract.v1.dynamicPools.history.get(
                        Mailgun.API.V1.DynamicPools.History.Request.GetQuery(
                            limit: limit,
                            includeSubaccounts: includeSubaccounts,
                            domain: domain,
                            before: before,
                            after: after,
                            movedTo: movedTo,
                            movedFrom: movedFrom
                        )
                    )
                }
            }
        }

        public struct Analytics: Sendable {
            let contract: Mailgun.API
            public var metrics: Mailgun.Path.V1.Analytics.Metrics { .init(contract: contract) }
            public var usage: Mailgun.Path.V1.Analytics.Usage { .init(contract: contract) }
            public var logs: Mailgun.Path.V1.Analytics.Logs { .init(contract: contract) }
            public var tags: Mailgun.Path.V1.Analytics.Tags { .init(contract: contract) }

            public struct Metrics: Sendable {
                let contract: Mailgun.API
                public func create(
                    start: String? = nil,
                    end: String? = nil,
                    resolution: String? = nil,
                    duration: String? = nil,
                    dimensions: [Mailgun.API.V1.Analytics.Metrics.Request.Create.Dimensions]? = nil,
                    metrics: [String]? = nil,
                    filter: Mailgun.API.V1.Analytics.Metrics.Request.Create.Filter? = nil,
                    includeSubaccounts: Bool? = nil,
                    includeAggregates: Bool? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAnalyticsInternalApiRegularMetricsResponse {
                    try await self.contract.v1.analytics.metrics.create(
                        Mailgun.API.V1.Analytics.Metrics.Request.Create(
                            start: start,
                            end: end,
                            resolution: resolution,
                            duration: duration,
                            dimensions: dimensions,
                            metrics: metrics,
                            filter: filter,
                            includeSubaccounts: includeSubaccounts,
                            includeAggregates: includeAggregates
                        )
                    )
                }
            }

            public struct Usage: Sendable {
                let contract: Mailgun.API
                public var metrics: Mailgun.Path.V1.Analytics.Usage.Metrics { .init(contract: contract) }

                public struct Metrics: Sendable {
                    let contract: Mailgun.API
                    public func create(
                        start: String? = nil,
                        end: String? = nil,
                        resolution: String? = nil,
                        duration: String? = nil,
                        dimensions: [Mailgun.API.V1.Analytics.Usage.Metrics.Request.Create.Dimensions]? = nil,
                        metrics: [Mailgun.API.V1.Analytics.Usage.Metrics.Request.Create.Metrics]? = nil,
                        filter: Mailgun.API.V1.Analytics.Usage.Metrics.Request.Create.Filter? = nil,
                        includeSubaccounts: Bool? = nil,
                        includeAggregates: Bool? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAnalyticsInternalApiUsageMetricsResponse {
                        try await self.contract.v1.analytics.usage.metrics.create(
                            Mailgun.API.V1.Analytics.Usage.Metrics.Request.Create(
                                start: start,
                                end: end,
                                resolution: resolution,
                                duration: duration,
                                dimensions: dimensions,
                                metrics: metrics,
                                filter: filter,
                                includeSubaccounts: includeSubaccounts,
                                includeAggregates: includeAggregates
                            )
                        )
                    }
                }
            }

            public struct Logs: Sendable {
                let contract: Mailgun.API
                public func create(
                    duration: String,
                    start: String? = nil,
                    end: String? = nil,
                    events: [Mailgun.API.V1.Analytics.Logs.Request.Create.Events]? = nil,
                    metricEvents: [Mailgun.API.V1.Analytics.Logs.Request.Create.MetricEvents]? = nil,
                    filter: Mailgun.API.V1.Analytics.Logs.Request.Create.Filter? = nil,
                    includeSubaccounts: Bool? = nil,
                    includeTotals: Bool? = nil,
                    pagination: Mailgun.GithubComMailgunLogsApiPkgApiModelPagination? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunLogsApiPkgApiModelLogsResponse {
                    try await self.contract.v1.analytics.logs.create(
                        Mailgun.API.V1.Analytics.Logs.Request.Create(
                            duration: duration,
                            start: start,
                            end: end,
                            events: events,
                            metricEvents: metricEvents,
                            filter: filter,
                            includeSubaccounts: includeSubaccounts,
                            includeTotals: includeTotals,
                            pagination: pagination
                        )
                    )
                }
            }

            public struct Tags: Sendable {
                let contract: Mailgun.API
                public var limits: Mailgun.Path.V1.Analytics.Tags.Limits { .init(contract: contract) }
                public func create(
                    pagination: Mailgun.GithubComMailgunTagsApiPkgApiModelPagination? = nil,
                    includeSubaccounts: Bool? = nil,
                    includeMetrics: Bool? = nil,
                    tag: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTagsApiPkgApiModelTagsResponse {
                    try await self.contract.v1.analytics.tags.create(
                        Mailgun.API.V1.Analytics.Tags.Request.Create(pagination: pagination, includeSubaccounts: includeSubaccounts, includeMetrics: includeMetrics, tag: tag)
                    )
                }
                public func replace(tag: String? = nil, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v1.analytics.tags.replace(Mailgun.API.V1.Analytics.Tags.Request.Replace(tag: tag, description: description))
                }
                public func delete(tag: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v1.analytics.tags.delete(Mailgun.API.V1.Analytics.Tags.Request.Delete(tag: tag))
                }

                public struct Limits: Sendable {
                    let contract: Mailgun.API
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTagsApiPkgApiModelTagLimitCountResponse { try await self.contract.v1.analytics.tags.limits.get() }
                }
            }
        }

        public struct Thresholds: Sendable {
            let contract: Mailgun.API
            public var alerts: Mailgun.Path.V1.Thresholds.Alerts { .init(contract: contract) }
            public var limits: Mailgun.Path.V1.Thresholds.Limits { .init(contract: contract) }
            public var hits: Mailgun.Path.V1.Thresholds.Hits { .init(contract: contract) }

            public struct Alerts: Sendable {
                let contract: Mailgun.API
                public var send: Mailgun.Path.V1.Thresholds.Alerts.Send { .init(contract: contract) }

                public struct Send: Sendable {
                    let contract: Mailgun.API
                    public func callAsFunction(_ name: String) -> Mailgun.Path.V1.Thresholds.Alerts.Send.Item { .init(contract: contract, name: name) }
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertListResponse { try await self.contract.v1.thresholds.alerts.send.get() }
                    public func create(
                        name: String,
                        metric: String,
                        comparator: String,
                        limit: String,
                        dimension: String,
                        period: String? = nil,
                        description: String? = nil,
                        alertChannels: [Mailgun.API.V1.Thresholds.Alerts.Send.Request.Create.AlertChannels]? = nil,
                        filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertItem {
                        try await self.contract.v1.thresholds.alerts.send.create(
                            Mailgun.API.V1.Thresholds.Alerts.Send.Request.Create(
                                name: name,
                                metric: metric,
                                comparator: comparator,
                                limit: limit,
                                dimension: dimension,
                                period: period,
                                description: description,
                                alertChannels: alertChannels,
                                filters: filters
                            )
                        )
                    }

                    public struct Item: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiSendAlertItem { try await self.contract.v1.thresholds.alerts.send.get(name: self.name) }
                        public func replace(
                            name: String,
                            metric: String,
                            comparator: String,
                            limit: String,
                            dimension: String,
                            period: String? = nil,
                            description: String? = nil,
                            alertChannels: [Mailgun.API.V1.Thresholds.Alerts.Send.Request.Replace.AlertChannels]? = nil,
                            filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
                        ) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                            try await self.contract.v1.thresholds.alerts.send.replace(
                                name: self.name,
                                Mailgun.API.V1.Thresholds.Alerts.Send.Request.Replace(
                                    name: name,
                                    metric: metric,
                                    comparator: comparator,
                                    limit: limit,
                                    dimension: dimension,
                                    period: period,
                                    description: description,
                                    alertChannels: alertChannels,
                                    filters: filters
                                )
                            )
                        }
                        public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.thresholds.alerts.send.delete(name: self.name) }
                    }
                }
            }

            public struct Limits: Sendable {
                let contract: Mailgun.API
                public func callAsFunction(_ name: String) -> Mailgun.Path.V1.Thresholds.Limits.Item { .init(contract: contract, name: name) }
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitListResponse { try await self.contract.v1.thresholds.limits.get() }
                public func create(
                    name: String,
                    metric: String,
                    comparator: String,
                    limit: String,
                    dimension: String,
                    period: String? = nil,
                    description: String? = nil,
                    filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem {
                    try await self.contract.v1.thresholds.limits.create(
                        Mailgun.API.V1.Thresholds.Limits.Request.Create(
                            name: name,
                            metric: metric,
                            comparator: comparator,
                            limit: limit,
                            dimension: dimension,
                            period: period,
                            description: description,
                            filters: filters
                        )
                    )
                }

                public struct Item: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem { try await self.contract.v1.thresholds.limits.get(name: self.name) }
                    public func replace(
                        name: String,
                        metric: String,
                        comparator: String,
                        limit: String,
                        dimension: String,
                        period: String? = nil,
                        description: String? = nil,
                        filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v1.thresholds.limits.replace(
                            name: self.name,
                            Mailgun.API.V1.Thresholds.Limits.Request.Replace(
                                name: name,
                                metric: metric,
                                comparator: comparator,
                                limit: limit,
                                dimension: dimension,
                                period: period,
                                description: description,
                                filters: filters
                            )
                        )
                    }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.thresholds.limits.delete(name: self.name) }
                }
            }

            public struct Hits: Sendable {
                let contract: Mailgun.API
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunThresholdsApiHitListResponse { try await self.contract.v1.thresholds.hits.get() }
            }
        }

        public struct Alerts: Sendable {
            let contract: Mailgun.API
            public var events: Mailgun.Path.V1.Alerts.Events { .init(contract: contract) }
            public var settings: Mailgun.Path.V1.Alerts.Settings { .init(contract: contract) }
            public var webhooks: Mailgun.Path.V1.Alerts.Webhooks { .init(contract: contract) }
            public var email: Mailgun.Path.V1.Alerts.Email { .init(contract: contract) }
            public var slack: Mailgun.Path.V1.Alerts.Slack { .init(contract: contract) }

            public struct Events: Sendable {
                let contract: Mailgun.API
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiListAlertsEventsResp { try await self.contract.v1.alerts.events.get() }
            }

            public struct Settings: Sendable {
                let contract: Mailgun.API
                public var events: Mailgun.Path.V1.Alerts.Settings.Events { .init(contract: contract) }
                public var slack: Mailgun.Path.V1.Alerts.Settings.Slack { .init(contract: contract) }
                public var webhooks: Mailgun.Path.V1.Alerts.Settings.Webhooks { .init(contract: contract) }
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiSettingsResponse { try await self.contract.v1.alerts.settings.get() }

                public struct Events: Sendable {
                    let contract: Mailgun.API
                    public func callAsFunction(_ id: String) -> Mailgun.Path.V1.Alerts.Settings.Events.Item { .init(contract: contract, id: id) }
                    public func create(
                        eventType: String,
                        channel: String,
                        settings: Mailgun.API.V1.Alerts.Settings.Events.Request.Create.Settings
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings {
                        try await self.contract.v1.alerts.settings.events.create(Mailgun.API.V1.Alerts.Settings.Events.Request.Create(eventType: eventType, channel: channel, settings: settings))
                    }

                    public struct Item: Sendable {
                        let contract: Mailgun.API
                        let id: String
                        public func replace(
                            eventType: String,
                            channel: String,
                            settings: Mailgun.API.V1.Alerts.Settings.Events.Request.Replace.Settings
                        ) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                            try await self.contract.v1.alerts.settings.events.replace(
                                id: self.id,
                                Mailgun.API.V1.Alerts.Settings.Events.Request.Replace(eventType: eventType, channel: channel, settings: settings)
                            )
                        }
                        public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.alerts.settings.events.delete(id: self.id) }
                    }
                }

                public struct Slack: Sendable {
                    let contract: Mailgun.API
                    public func replace(token: String, teamId: String? = nil, teamName: String? = nil, scope: String? = nil) async throws(Mailgun.Failure) {
                        try await self.contract.v1.alerts.settings.slack.replace(Mailgun.API.V1.Alerts.Settings.Slack.Request.Replace(token: token, teamId: teamId, teamName: teamName, scope: scope))
                    }
                    public func delete() async throws(Mailgun.Failure) { try await self.contract.v1.alerts.settings.slack.delete() }
                }

                public struct Webhooks: Sendable {
                    let contract: Mailgun.API
                    public var signingKey: Mailgun.Path.V1.Alerts.Settings.Webhooks.SigningKey { .init(contract: contract) }

                    public struct SigningKey: Sendable {
                        let contract: Mailgun.API
                        public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiResetWebhooksSigningKeyResp {
                            try await self.contract.v1.alerts.settings.webhooks.signingKey.replace()
                        }
                    }
                }
            }

            public struct Webhooks: Sendable {
                let contract: Mailgun.API
                public var test: Mailgun.Path.V1.Alerts.Webhooks.Test { .init(contract: contract) }

                public struct Test: Sendable {
                    let contract: Mailgun.API
                    public func create(eventType: String, url: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v1.alerts.webhooks.test.create(Mailgun.API.V1.Alerts.Webhooks.Test.Request.Create(eventType: eventType, url: url))
                    }
                }
            }

            public struct Email: Sendable {
                let contract: Mailgun.API
                public var test: Mailgun.Path.V1.Alerts.Email.Test { .init(contract: contract) }

                public struct Test: Sendable {
                    let contract: Mailgun.API
                    public func create(eventType: String, emails: [String]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v1.alerts.email.test.create(Mailgun.API.V1.Alerts.Email.Test.Request.Create(eventType: eventType, emails: emails))
                    }
                }
            }

            public struct Slack: Sendable {
                let contract: Mailgun.API
                public var test: Mailgun.Path.V1.Alerts.Slack.Test { .init(contract: contract) }
                public var oauth: Mailgun.Path.V1.Alerts.Slack.Oauth { .init(contract: contract) }
                public var channels: Mailgun.Path.V1.Alerts.Slack.Channels { .init(contract: contract) }

                public struct Test: Sendable {
                    let contract: Mailgun.API
                    public func create(eventType: String, channelIds: [String]? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v1.alerts.slack.test.create(Mailgun.API.V1.Alerts.Slack.Test.Request.Create(eventType: eventType, channelIds: channelIds))
                    }
                }

                public struct Oauth: Sendable {
                    let contract: Mailgun.API
                    public func delete() async throws(Mailgun.Failure) { try await self.contract.v1.alerts.slack.oauth.delete() }
                }

                public struct Channels: Sendable {
                    let contract: Mailgun.API
                    public func callAsFunction(_ id: String) -> Mailgun.Path.V1.Alerts.Slack.Channels.Item { .init(contract: contract, id: id) }
                    public func get(page: String? = nil, limit: Int64? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiListSlackChannelsResp {
                        try await self.contract.v1.alerts.slack.channels.get(Mailgun.API.V1.Alerts.Slack.Channels.Request.GetQueryQuery(page: page, limit: limit))
                    }

                    public struct Item: Sendable {
                        let contract: Mailgun.API
                        let id: String
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiSlackChannel { try await self.contract.v1.alerts.slack.channels.get(id: self.id) }
                    }
                }
            }
        }

        public struct Keys: Sendable {
            let contract: Mailgun.API
            public var `public`: Mailgun.Path.V1.Keys.Public { .init(contract: contract) }
            public func list(domainName: String? = nil, kind: Mailgun.API.V1.Keys.Request.ListQuery.Kind? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysKeysResp {
                try await self.contract.v1.keys.list(Mailgun.API.V1.Keys.Request.ListQuery(domainName: domainName, kind: kind))
            }
            public func create(
                role: Mailgun.API.V1.Keys.Request.Create.Values.Role,
                domainName: String? = nil,
                kind: Mailgun.API.V1.Keys.Request.Create.Values.Kind? = nil,
                description: String? = nil,
                expiration: Int64? = nil,
                userId: String? = nil,
                userName: String? = nil,
                email: String? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysCreateKeyResp {
                try await self.contract.v1.keys.create(
                    Mailgun.API.V1.Keys.Request.Create(
                        role: role,
                        domainName: domainName,
                        kind: kind,
                        description: description,
                        expiration: expiration,
                        userId: userId,
                        userName: userName,
                        email: email
                    )
                )
            }

            public struct Public: Sendable {
                let contract: Mailgun.API
                public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysPublicKeyResp { try await self.contract.v1.keys.`public`.create() }
            }
        }

        public struct Webhook: Sendable {
            let contract: Mailgun.API
            let webhookId: String
            public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhookView { try await self.contract.v1.webhooks.get(webhookId: self.webhookId) }
            public func replace(
                eventTypes: Mailgun.API.V1.Webhooks.Request.Replace.Values.EventTypes,
                url: String,
                description: String? = nil,
                excludeSubaccounts: Bool? = nil
            ) async throws(Mailgun.Failure) {
                try await self.contract.v1.webhooks.replace(
                    webhookId: self.webhookId,
                    Mailgun.API.V1.Webhooks.Request.Replace(eventTypes: eventTypes, url: url, description: description, excludeSubaccounts: excludeSubaccounts)
                )
            }
            public func delete() async throws(Mailgun.Failure) { try await self.contract.v1.webhooks.delete(webhookId: self.webhookId) }
        }

        public struct Key: Sendable {
            let contract: Mailgun.API
            let keyId: String
            public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.keys.delete(keyId: self.keyId) }
        }
    }
}
