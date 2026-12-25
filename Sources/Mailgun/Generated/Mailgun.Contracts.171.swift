public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import JSON

extension Mailgun.Path {
    public struct V3: Sendable {
        let contract: Mailgun.API
        public var domains: Mailgun.Path.V3.Domains { .init(contract: contract) }
        public var ips: Mailgun.Path.V3.Ips { .init(contract: contract) }
        public var dynamicPools: Mailgun.Path.V3.DynamicPools { .init(contract: contract) }
        public var ipPools: Mailgun.Path.V3.IpPools { .init(contract: contract) }
        public var ipWarmups: Mailgun.Path.V3.IpWarmups { .init(contract: contract) }
        public var stats: Mailgun.Path.V3.Stats { .init(contract: contract) }
        public var routes: Mailgun.Path.V3.Routes { .init(contract: contract) }
        public var lists: Mailgun.Path.V3.Lists { .init(contract: contract) }
        public var forwards: Mailgun.Path.V3.Forwards { .init(contract: contract) }
        public var address: Mailgun.Path.V3.Address { .init(contract: contract) }
        public func listAddress(_ listAddress: String) -> Mailgun.Path.V3.ListAddress { .init(contract: contract, listAddress: listAddress) }
        public func list(_ listId: String) -> Mailgun.Path.V3.List { .init(contract: contract, listId: listId) }
        public func callAsFunction(_ domainName: String) -> Mailgun.Path.V3.Item { .init(contract: contract, domainName: domainName) }
        public func callAsFunction(_ domain: String) -> Mailgun.Path.V3.ItemStep { .init(contract: contract, domain: domain) }

        public struct Domains: Sendable {
            let contract: Mailgun.API
            public var dynamicPools: Mailgun.Path.V3.Domains.DynamicPools { .init(contract: contract) }
            public var all: Mailgun.Path.V3.Domains.All { .init(contract: contract) }
            public func callAsFunction(_ domainName: String) -> Mailgun.Path.V3.Domains.Item { .init(contract: contract, domainName: domainName) }
            public func callAsFunction(_ domain: String) -> Mailgun.Path.V3.Domains.ItemStep { .init(contract: contract, domain: domain) }
            public func callAsFunction(_ name: String) -> Mailgun.Path.V3.Domains.ItemStepStep { .init(contract: contract, name: name) }

            public struct DynamicPools: Sendable {
                let contract: Mailgun.API
                public var assignable: Mailgun.Path.V3.Domains.DynamicPools.Assignable { .init(contract: contract) }

                public struct Assignable: Sendable {
                    let contract: Mailgun.API
                    public func get(subaccountId: String? = nil, domain: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.domains.dynamicPools.assignable.get(Mailgun.API.V3.Domains.DynamicPools.Assignable.Request.GetQuery(subaccountId: subaccountId, domain: domain))
                    }
                }
            }

            public struct All: Sendable {
                let contract: Mailgun.API
                public var dynamicPools: Mailgun.Path.V3.Domains.All.DynamicPools { .init(contract: contract) }

                public struct DynamicPools: Sendable {
                    let contract: Mailgun.API
                    public var enroll: Mailgun.Path.V3.Domains.All.DynamicPools.Enroll { .init(contract: contract) }

                    public struct Enroll: Sendable {
                        let contract: Mailgun.API
                        public func create(includeSubaccounts: Bool) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                            try await self.contract.v3.domains.all.dynamicPools.enroll.create(
                                Mailgun.API.V3.Domains.All.DynamicPools.Enroll.Request.CreateQuery(includeSubaccounts: includeSubaccounts)
                            )
                        }
                    }
                }
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public var messages: Mailgun.Path.V3.Domains.Item.Messages { .init(contract: contract, domainName: domainName) }
                public var webhooks: Mailgun.Path.V3.Domains.Item.Webhooks { .init(contract: contract, domainName: domainName) }
                public var credentials: Mailgun.Path.V3.Domains.Item.Credentials { .init(contract: contract, domainName: domainName) }
                public func storageKey(_ storageKey: String) -> Mailgun.Path.V3.Domains.Item.StorageKey { .init(contract: contract, domainName: domainName, storageKey: storageKey) }
                public func webhook(_ webhookName: String) -> Mailgun.Path.V3.Domains.Item.Webhook { .init(contract: contract, domainName: domainName, webhookName: webhookName) }
                public func spec(_ spec: String) -> Mailgun.Path.V3.Domains.Item.Spec { .init(contract: contract, domainName: domainName, spec: spec) }

                public struct Messages: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                }

                public struct Webhooks: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                }

                public struct Credentials: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    public func list(skip: Int64? = nil, limit: Int64? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsListCredsResp {
                        try await self.contract.v3.domains.credentials.list(domainName: self.domainName, Mailgun.API.V3.Domains.Credentials.Request.ListQuery(skip: skip, limit: limit))
                    }
                    public func create(
                        login: String,
                        mailbox: String? = nil,
                        system: Bool? = nil,
                        password: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsCreateCredsResp {
                        try await self.contract.v3.domains.credentials.create(
                            domainName: self.domainName,
                            Mailgun.API.V3.Domains.Credentials.Request.Create(login: login, mailbox: mailbox, system: system, password: password)
                        )
                    }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsDeleteDomainCredsResp {
                        try await self.contract.v3.domains.credentials.delete(domainName: self.domainName)
                    }
                }

                public struct StorageKey: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let storageKey: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunInfluxHttpapiGetMessageResponseBasicExample {
                        try await self.contract.v3.domains.messages.get(domainName: self.domainName, storageKey: self.storageKey)
                    }
                    public func update(to: String) async throws(Mailgun.Failure) -> Mailgun.Queued {
                        try await self.contract.v3.domains.messages.update(domainName: self.domainName, storageKey: self.storageKey, Mailgun.API.V3.Domains.Messages.Request.Update(to: to))
                    }
                }

                public struct Webhook: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let webhookName: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainWebhookResp {
                        try await self.contract.v3.domains.webhooks.get(domainName: self.domainName, webhookName: self.webhookName)
                    }
                    public func replace(url: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp {
                        try await self.contract.v3.domains.webhooks.replace(domainName: self.domainName, webhookName: self.webhookName, Mailgun.API.V3.Domains.Webhooks.Request.Replace(url: url))
                    }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp {
                        try await self.contract.v3.domains.webhooks.delete(domainName: self.domainName, webhookName: self.webhookName)
                    }
                }

                public struct Spec: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let spec: String
                    public func replace(password: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsCreateCredsResp {
                        try await self.contract.v3.domains.credentials.replace(domainName: self.domainName, spec: self.spec, Mailgun.API.V3.Domains.Credentials.Request.Replace(password: password))
                    }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusCredentialsDeleteCredsResp {
                        try await self.contract.v3.domains.credentials.delete(domainName: self.domainName, spec: self.spec)
                    }
                }
            }

            public struct ItemStep: Sendable {
                let contract: Mailgun.API
                let domain: String
                public var webhooks: Mailgun.Path.V3.Domains.ItemStep.Webhooks { .init(contract: contract, domain: domain) }
                public var tag: Mailgun.Path.V3.Domains.ItemStep.Tag { .init(contract: contract, domain: domain) }
                public var limits: Mailgun.Path.V3.Domains.ItemStep.Limits { .init(contract: contract, domain: domain) }

                public struct Webhooks: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
                        try await self.contract.v3.domains.webhooks.get(domain: self.domain)
                    }
                    public func create(
                        id: Mailgun.API.V3.Domains.Webhooks.Request.Create.Values.Id,
                        url: String
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp {
                        try await self.contract.v3.domains.webhooks.create(domain: self.domain, Mailgun.API.V3.Domains.Webhooks.Request.Create(id: id, url: url))
                    }
                }

                public struct Tag: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public var devices: Mailgun.Path.V3.Domains.ItemStep.Tag.Devices { .init(contract: contract, domain: domain) }
                    public var providers: Mailgun.Path.V3.Domains.ItemStep.Tag.Providers { .init(contract: contract, domain: domain) }
                    public var countries: Mailgun.Path.V3.Domains.ItemStep.Tag.Countries { .init(contract: contract, domain: domain) }

                    public struct Devices: Sendable {
                        let contract: Mailgun.API
                        let domain: String
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatTypesResponse { try await self.contract.v3.domains.tag.devices.get(domain: self.domain) }
                    }

                    public struct Providers: Sendable {
                        let contract: Mailgun.API
                        let domain: String
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatTypesResponse {
                            try await self.contract.v3.domains.tag.providers.get(domain: self.domain)
                        }
                    }

                    public struct Countries: Sendable {
                        let contract: Mailgun.API
                        let domain: String
                        public func get() async throws(Mailgun.Failure) { try await self.contract.v3.domains.tag.countries.get(domain: self.domain) }
                    }
                }

                public struct Limits: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public var tag: Mailgun.Path.V3.Domains.ItemStep.Limits.Tag { .init(contract: contract, domain: domain) }

                    public struct Tag: Sendable {
                        let contract: Mailgun.API
                        let domain: String
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutModelTypesTagLimitItem {
                            try await self.contract.v3.domains.limits.tag.get(domain: self.domain)
                        }
                    }
                }
            }

            public struct ItemStepStep: Sendable {
                let contract: Mailgun.API
                let name: String
                public var tracking: Mailgun.Path.V3.Domains.ItemStepStep.Tracking { .init(contract: contract, name: name) }
                public var dkimAuthority: Mailgun.Path.V3.Domains.ItemStepStep.DkimAuthority { .init(contract: contract, name: name) }
                public var dkimSelector: Mailgun.Path.V3.Domains.ItemStepStep.DkimSelector { .init(contract: contract, name: name) }
                public var sendingQueues: Mailgun.Path.V3.Domains.ItemStepStep.SendingQueues { .init(contract: contract, name: name) }
                public var ips: Mailgun.Path.V3.Domains.ItemStepStep.Ips { .init(contract: contract, name: name) }
                public var pool: Mailgun.Path.V3.Domains.ItemStepStep.Pool { .init(contract: contract, name: name) }
                public var dynamicPools: Mailgun.Path.V3.Domains.ItemStepStep.DynamicPools { .init(contract: contract, name: name) }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.domains.delete(name: self.name) }

                public struct Tracking: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public var click: Mailgun.Path.V3.Domains.ItemStepStep.Tracking.Click { .init(contract: contract, name: name) }
                    public var open: Mailgun.Path.V3.Domains.ItemStepStep.Tracking.Open { .init(contract: contract, name: name) }
                    public var unsubscribe: Mailgun.Path.V3.Domains.ItemStepStep.Tracking.Unsubscribe { .init(contract: contract, name: name) }
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainTrackingResp { try await self.contract.v3.domains.tracking.get(name: self.name) }

                    public struct Click: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func replace(active: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingClickResp {
                            try await self.contract.v3.domains.tracking.click.replace(name: self.name, Mailgun.API.V3.Domains.Tracking.Click.Request.Replace(active: active))
                        }
                    }

                    public struct Open: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func replace(active: Bool? = nil, placeAtTheTop: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp {
                            try await self.contract.v3.domains.tracking.open.replace(
                                name: self.name,
                                Mailgun.API.V3.Domains.Tracking.Open.Request.Replace(active: active, placeAtTheTop: placeAtTheTop)
                            )
                        }
                    }

                    public struct Unsubscribe: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        public func replace(
                            active: Bool? = nil,
                            htmlFooter: String? = nil,
                            textFooter: String? = nil
                        ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingUnsubscribeResp {
                            try await self.contract.v3.domains.tracking.unsubscribe.replace(
                                name: self.name,
                                Mailgun.API.V3.Domains.Tracking.Unsubscribe.Request.Replace(active: active, htmlFooter: htmlFooter, textFooter: textFooter)
                            )
                        }
                    }
                }

                public struct DkimAuthority: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func replace(itself: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiReassignDkimAuthorityResp {
                        try await self.contract.v3.domains.dkimAuthority.replace(name: self.name, Mailgun.API.V3.Domains.DkimAuthority.Request.Replace(itself: itself))
                    }
                }

                public struct DkimSelector: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func replace(dkimSelector: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.domains.dkimSelector.replace(name: self.name, Mailgun.API.V3.Domains.DkimSelector.Request.Replace(dkimSelector: dkimSelector))
                    }
                }

                public struct SendingQueues: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp {
                        try await self.contract.v3.domains.sendingQueues.get(name: self.name)
                    }
                }

                public struct Ips: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func callAsFunction(_ ip: String) -> Mailgun.Path.V3.Domains.ItemStepStep.Ips.Item { .init(contract: contract, name: name, ip: ip) }

                    public struct Item: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        let ip: String
                        public func delete(ip: String? = nil, poolId: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                            try await self.contract.v3.domains.ips.delete(name: self.name, ip: self.ip, Mailgun.API.V3.Domains.Ips.Request.DeleteQuery(ip: ip, poolId: poolId))
                        }
                    }
                }

                public struct Pool: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func callAsFunction(_ ip: String) -> Mailgun.Path.V3.Domains.ItemStepStep.Pool.Item { .init(contract: contract, name: name, ip: ip) }

                    public struct Item: Sendable {
                        let contract: Mailgun.API
                        let name: String
                        let ip: String
                        public func delete(ip: String? = nil, poolId: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                            try await self.contract.v3.domains.pool.delete(name: self.name, ip: self.ip, Mailgun.API.V3.Domains.Pool.Request.DeleteQuery(ip: ip, poolId: poolId))
                        }
                    }
                }

                public struct DynamicPools: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func create(replacementIp: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.domains.dynamicPools.create(name: self.name, Mailgun.API.V3.Domains.DynamicPools.Request.CreateQuery(replacementIp: replacementIp))
                    }
                    public func delete(replacementIp: String, replacementPoolId: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.domains.dynamicPools.delete(
                            name: self.name,
                            Mailgun.API.V3.Domains.DynamicPools.Request.DeleteQuery(replacementIp: replacementIp, replacementPoolId: replacementPoolId)
                        )
                    }
                }
            }
        }

        public struct Ips: Sendable {
            let contract: Mailgun.API
            public var domain: Mailgun.Path.V3.Ips.Domain { .init(contract: contract) }
            public var account: Mailgun.Path.V3.Ips.Account { .init(contract: contract) }
            public var request: Mailgun.Path.V3.Ips.Request { .init(contract: contract) }
            public var details: Mailgun.Path.V3.Ips.Details { .init(contract: contract) }
            public var subaccounts: Mailgun.Path.V3.Ips.Subaccounts { .init(contract: contract) }
            public func callAsFunction(_ ip: String) -> Mailgun.Path.V3.Ips.Item { .init(contract: contract, ip: ip) }
            public func callAsFunction(_ addr: String) -> Mailgun.Path.V3.Ips.ItemStep { .init(contract: contract, addr: addr) }
            public func list(dedicated: Bool? = nil, enabled: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountListIpsDocResponse {
                try await self.contract.v3.ips.list(Mailgun.API.V3.Ips.RequestValues.ListQuery(dedicated: dedicated, enabled: enabled))
            }

            public struct Domain: Sendable {
                let contract: Mailgun.API
                public func callAsFunction(_ name: String) -> Mailgun.Path.V3.Ips.Domain.Item { .init(contract: contract, name: name) }

                public struct Item: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiDomainDippSpilloverDIPPSpilloverResponseDoc {
                        try await self.contract.v3.ips.domain.get(name: self.name)
                    }
                    public func update(extraDedicatedIps: Mailgun.API.V3.Ips.Domain.Request.Update.ExtraDedicatedIps) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.ips.domain.update(name: self.name, Mailgun.API.V3.Ips.Domain.Request.Update(extraDedicatedIps: extraDedicatedIps))
                    }
                }
            }

            public struct Account: Sendable {
                let contract: Mailgun.API
                public var settings: Mailgun.Path.V3.Ips.Account.Settings { .init(contract: contract) }

                public struct Settings: Sendable {
                    let contract: Mailgun.API
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountDippSpilloverDIPPSpilloverResponseDoc {
                        try await self.contract.v3.ips.account.settings.get()
                    }
                    public func update(extraDedicatedIps: Mailgun.API.V3.Ips.Account.Settings.Request.Update.ExtraDedicatedIps) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.ips.account.settings.update(Mailgun.API.V3.Ips.Account.Settings.Request.Update(extraDedicatedIps: extraDedicatedIps))
                    }
                }
            }

            public struct Request: Sendable {
                let contract: Mailgun.API
                public var new: Mailgun.Path.V3.Ips.Request.New { .init(contract: contract) }

                public struct New: Sendable {
                    let contract: Mailgun.API
                    public func get() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ips.request.new.get() }
                    public func create() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ips.request.new.create() }
                }
            }

            public struct Details: Sendable {
                let contract: Mailgun.API
                public var all: Mailgun.Path.V3.Ips.Details.All { .init(contract: contract) }

                public struct All: Sendable {
                    let contract: Mailgun.API
                    public func list(
                        limit: Int64? = nil,
                        skip: Int64? = nil,
                        poolId: String? = nil,
                        domainId: String? = nil,
                        subaccountId: String? = nil,
                        ip: String? = nil,
                        sortBy: String? = nil,
                        sortOrder: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountListIpsDetailedIPsResponseDoc {
                        try await self.contract.v3.ips.details.all.list(
                            Mailgun.API.V3.Ips.Details.All.Request.ListQuery(
                                limit: limit,
                                skip: skip,
                                poolId: poolId,
                                domainId: domainId,
                                subaccountId: subaccountId,
                                ip: ip,
                                sortBy: sortBy,
                                sortOrder: sortOrder
                            )
                        )
                    }
                }
            }

            public struct Subaccounts: Sendable {
                let contract: Mailgun.API
                public func update() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ips.subaccounts.update() }
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let ip: String
                public var domains: Mailgun.Path.V3.Ips.Item.Domains { .init(contract: contract, ip: ip) }
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountGetDocResponse { try await self.contract.v3.ips.get(ip: self.ip) }

                public struct Domains: Sendable {
                    let contract: Mailgun.API
                    let ip: String
                    public func list(limit: Int64, search: String, skip: Int64) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountDomainsResponse {
                        try await self.contract.v3.ips.domains.list(ip: self.ip, Mailgun.API.V3.Ips.Domains.Request.ListQuery(limit: limit, search: search, skip: skip))
                    }
                    public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse { try await self.contract.v3.ips.domains.create(ip: self.ip) }
                    public func delete(alternative: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse {
                        try await self.contract.v3.ips.domains.delete(ip: self.ip, Mailgun.API.V3.Ips.Domains.Request.DeleteQuery(alternative: alternative))
                    }
                }
            }

            public struct ItemStep: Sendable {
                let contract: Mailgun.API
                let addr: String
                public func ipBand(ipBand: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.ips.ipBand(addr: self.addr, Mailgun.API.V3.Ips.RequestValues.IpBand(ipBand: ipBand))
                }
            }
        }

        public struct DynamicPools: Sendable {
            let contract: Mailgun.API
            public var all: Mailgun.Path.V3.DynamicPools.All { .init(contract: contract) }
            public func callAsFunction(_ poolName: String, _ ip: String) -> Mailgun.Path.V3.DynamicPools.Item { .init(contract: contract, poolName: poolName, ip: ip) }
            public func callAsFunction(_ poolName: String) -> Mailgun.Path.V3.DynamicPools.ItemStep { .init(contract: contract, poolName: poolName) }
            public func get() async throws(Mailgun.Failure) -> [String: JSON] { try await self.contract.v3.dynamicPools.get() }

            public struct All: Sendable {
                let contract: Mailgun.API
                public func create(goodReputation: String, poorReputation: String, newSenders: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.dynamicPools.all.create(
                        Mailgun.API.V3.DynamicPools.All.Request.Create(goodReputation: goodReputation, poorReputation: poorReputation, newSenders: newSenders)
                    )
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.dynamicPools.all.delete() }
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let poolName: String
                let ip: String
                public func update() async throws(Mailgun.Failure) -> String { try await self.contract.v3.dynamicPools.update(poolName: self.poolName, ip: self.ip) }
            }

            public struct ItemStep: Sendable {
                let contract: Mailgun.API
                let poolName: String
                public func update(addIp: String, removeIp: String) async throws(Mailgun.Failure) -> String {
                    try await self.contract.v3.dynamicPools.update(poolName: self.poolName, Mailgun.API.V3.DynamicPools.Request.UpdatePoolNameRequest(addIp: addIp, removeIp: removeIp))
                }
            }
        }

        public struct IpPools: Sendable {
            let contract: Mailgun.API
            public func callAsFunction(_ poolId: String) -> Mailgun.Path.V3.IpPools.Item { .init(contract: contract, poolId: poolId) }
            public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiIpPoolsListSuccessResponse { try await self.contract.v3.ipPools.get() }
            public func create(description: String, name: String, ip: String? = nil) async throws(Mailgun.Failure) -> String {
                try await self.contract.v3.ipPools.create(Mailgun.API.V3.IpPools.Request.Create(description: description, name: name, ip: ip))
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let poolId: String
                public var domains: Mailgun.Path.V3.IpPools.Item.Domains { .init(contract: contract, poolId: poolId) }
                public var ips: Mailgun.Path.V3.IpPools.Item.Ips { .init(contract: contract, poolId: poolId) }
                public var delegate: Mailgun.Path.V3.IpPools.Item.Delegate { .init(contract: contract, poolId: poolId) }
                public func ip(_ ip: String) -> Mailgun.Path.V3.IpPools.Item.Ip { .init(contract: contract, poolId: poolId, ip: ip) }
                public func get() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ipPools.get(poolId: self.poolId) }
                public func update(
                    addIp: String? = nil,
                    description: String? = nil,
                    linkDomain: String? = nil,
                    name: String? = nil,
                    removeIp: String? = nil,
                    unlinkDomain: String? = nil
                ) async throws(Mailgun.Failure) -> String {
                    try await self.contract.v3.ipPools.update(
                        poolId: self.poolId,
                        Mailgun.API.V3.IpPools.Request.Update(addIp: addIp, description: description, linkDomain: linkDomain, name: name, removeIp: removeIp, unlinkDomain: unlinkDomain)
                    )
                }
                public func delete(ip: String, poolId: String) async throws(Mailgun.Failure) -> String {
                    try await self.contract.v3.ipPools.delete(poolId: self.poolId, Mailgun.API.V3.IpPools.Request.DeleteQuery(ip: ip, poolId: poolId))
                }
                public func ipsJson(ips: [String]) async throws(Mailgun.Failure) -> String {
                    try await self.contract.v3.ipPools.ipsJson(poolId: self.poolId, Mailgun.API.V3.IpPools.Request.IpsJson(ips: ips))
                }

                public struct Domains: Sendable {
                    let contract: Mailgun.API
                    let poolId: String
                    public func get(limit: Int64? = nil, page: String? = nil, search: String? = nil, sortBy: String? = nil, sortOrder: String? = nil) async throws(Mailgun.Failure) -> String {
                        try await self.contract.v3.ipPools.domains.get(
                            poolId: self.poolId,
                            Mailgun.API.V3.IpPools.Domains.Request.GetQuery(limit: limit, page: page, search: search, sortBy: sortBy, sortOrder: sortOrder)
                        )
                    }
                }

                public struct Ips: Sendable {
                    let contract: Mailgun.API
                    let poolId: String
                }

                public struct Delegate: Sendable {
                    let contract: Mailgun.API
                    let poolId: String
                    public func replace(subaccountId: String) async throws(Mailgun.Failure) -> String {
                        try await self.contract.v3.ipPools.delegate.replace(poolId: self.poolId, Mailgun.API.V3.IpPools.Delegate.Request.Replace(subaccountId: subaccountId))
                    }
                    public func delete(subaccountId: String) async throws(Mailgun.Failure) -> String {
                        try await self.contract.v3.ipPools.delegate.delete(poolId: self.poolId, Mailgun.API.V3.IpPools.Delegate.Request.Delete(subaccountId: subaccountId))
                    }
                }

                public struct Ip: Sendable {
                    let contract: Mailgun.API
                    let poolId: String
                    let ip: String
                    public func replace() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ipPools.ips.replace(poolId: self.poolId, ip: self.ip) }
                    public func delete() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ipPools.ips.delete(poolId: self.poolId, ip: self.ip) }
                }
            }
        }

        public struct IpWarmups: Sendable {
            let contract: Mailgun.API
            public func callAsFunction(_ addr: String) -> Mailgun.Path.V3.IpWarmups.Item { .init(contract: contract, addr: addr) }
            public func get(page: String? = nil, limit: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                try await self.contract.v3.ipWarmups.get(Mailgun.API.V3.IpWarmups.Request.GetQueryQuery(page: page, limit: limit))
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let addr: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ipWarmups.get(addr: self.addr) }
                public func update() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ipWarmups.update(addr: self.addr) }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.ipWarmups.delete(addr: self.addr) }
            }
        }

        public struct Stats: Sendable {
            let contract: Mailgun.API
            public var total: Mailgun.Path.V3.Stats.Total { .init(contract: contract) }
            public var filter: Mailgun.Path.V3.Stats.Filter { .init(contract: contract) }

            public struct Total: Sendable {
                let contract: Mailgun.API
                public var domains: Mailgun.Path.V3.Stats.Total.Domains { .init(contract: contract) }
                public func get(
                    event: String,
                    start: String? = nil,
                    end: String? = nil,
                    resolution: String? = nil,
                    duration: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
                    try await self.contract.v3.stats.total.get(Mailgun.API.V3.Stats.Total.Request.GetQueryQuery(event: event, start: start, end: end, resolution: resolution, duration: duration))
                }

                public struct Domains: Sendable {
                    let contract: Mailgun.API
                    public func get(event: String, timestamp: String, limit: String? = nil, resolution: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
                        try await self.contract.v3.stats.total.domains.get(
                            Mailgun.API.V3.Stats.Total.Domains.Request.GetQuery(event: event, timestamp: timestamp, limit: limit, resolution: resolution)
                        )
                    }
                }
            }

            public struct Filter: Sendable {
                let contract: Mailgun.API
                public func get(
                    event: String,
                    start: String? = nil,
                    end: String? = nil,
                    resolution: String? = nil,
                    duration: String? = nil,
                    filter: String? = nil,
                    group: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
                    try await self.contract.v3.stats.filter.get(
                        Mailgun.API.V3.Stats.Filter.Request.GetQuery(event: event, start: start, end: end, resolution: resolution, duration: duration, filter: filter, group: group)
                    )
                }
            }
        }

        public struct Routes: Sendable {
            let contract: Mailgun.API
            public var match: Mailgun.Path.V3.Routes.Match { .init(contract: contract) }
            public func callAsFunction(_ id: String) -> Mailgun.Path.V3.Routes.Item { .init(contract: contract, id: id) }
            public func list(skip: String? = nil, limit: String? = nil) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.List {
                try await self.contract.v3.routes.list(Mailgun.API.V3.Routes.Request.ListQuery(skip: skip, limit: limit))
            }
            public func create(expression: String, priority: Int64? = nil, description: String? = nil, action: [String]? = nil) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Create {
                try await self.contract.v3.routes.create(Mailgun.API.V3.Routes.Request.Create(expression: expression, priority: priority, description: description, action: action))
            }

            public struct Match: Sendable {
                let contract: Mailgun.API
                public func get(address: String) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Match.Reply.Get {
                    try await self.contract.v3.routes.match.get(Mailgun.API.V3.Routes.Match.Request.GetQuery(address: address))
                }
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let id: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Get { try await self.contract.v3.routes.get(id: self.id) }
                public func replace(
                    id: String? = nil,
                    priority: Int64? = nil,
                    description: String? = nil,
                    expression: String? = nil,
                    action: [String]? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Replace {
                    try await self.contract.v3.routes.replace(
                        id: self.id,
                        Mailgun.API.V3.Routes.Request.Replace(id: id, priority: priority, description: description, expression: expression, action: action)
                    )
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.API.V3.Routes.Reply.Delete { try await self.contract.v3.routes.delete(id: self.id) }
            }
        }

        public struct Lists: Sendable {
            let contract: Mailgun.API
            public var pages: Mailgun.Path.V3.Lists.Pages { .init(contract: contract) }
            public func list(limit: String? = nil, skip: String? = nil, address: String? = nil) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Reply.List {
                try await self.contract.v3.lists.list(Mailgun.API.V3.Lists.Request.ListQuery(limit: limit, skip: skip, address: address))
            }
            public func create(
                address: String,
                name: String? = nil,
                description: String? = nil,
                accessLevel: String? = nil,
                replyPreference: String? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Reply.Create {
                try await self.contract.v3.lists.create(
                    Mailgun.API.V3.Lists.Request.Create(address: address, name: name, description: description, accessLevel: accessLevel, replyPreference: replyPreference)
                )
            }

            public struct Pages: Sendable {
                let contract: Mailgun.API
                public func get(limit: Int64? = nil) async throws(Mailgun.Failure) -> Mailgun.PaginateMailingListResponse {
                    try await self.contract.v3.lists.pages.get(Mailgun.API.V3.Lists.Pages.Request.GetQuery(limit: limit))
                }
            }
        }

        public struct Forwards: Sendable {
            let contract: Mailgun.API
            public func callAsFunction(_ id: String) -> Mailgun.Path.V3.Forwards.Item { .init(contract: contract, id: id) }
            public func get(
                page: String,
                limit: Int64,
                domainName: String? = nil,
                search: String? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiListForwardsRulesResp {
                try await self.contract.v3.forwards.get(Mailgun.API.V3.Forwards.Request.GetQueryQuery(page: page, limit: limit, domainName: domainName, search: search))
            }
            public func create(match: String, forwardUrl: String, forwardRecipient: String, forwardStore: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule
            {
                try await self.contract.v3.forwards.create(
                    Mailgun.API.V3.Forwards.Request.CreateQuery(match: match, forwardUrl: forwardUrl, forwardRecipient: forwardRecipient, forwardStore: forwardStore)
                )
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let id: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule { try await self.contract.v3.forwards.get(id: self.id) }
                public func replace(
                    match: String? = nil,
                    forwardUrl: String? = nil,
                    forwardRecipient: String? = nil,
                    forwardStore: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule {
                    try await self.contract.v3.forwards.replace(
                        id: self.id,
                        Mailgun.API.V3.Forwards.Request.ReplaceQuery(match: match, forwardUrl: forwardUrl, forwardRecipient: forwardRecipient, forwardStore: forwardStore)
                    )
                }
                public func delete(domainName: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.forwards.delete(id: self.id, Mailgun.API.V3.Forwards.Request.DeleteQuery(domainName: domainName))
                }
            }
        }

        public struct Address: Sendable {
            let contract: Mailgun.API
            public var validate: Mailgun.Path.V3.Address.Validate { .init(contract: contract) }
            public var `private`: Mailgun.Path.V3.Address.Private { .init(contract: contract) }
            public var parse: Mailgun.Path.V3.Address.Parse { .init(contract: contract) }
            public var `public`: Mailgun.Path.V3.Address.Public { .init(contract: contract) }
            public var platform: Mailgun.Path.V3.Address.Platform { .init(contract: contract) }

            public struct Validate: Sendable {
                let contract: Mailgun.API
                public func get(address: String, mailboxVerification: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response {
                    try await self.contract.v3.address.validate.get(Mailgun.API.V3.Address.Validate.Request.GetQuery(address: address, mailboxVerification: mailboxVerification))
                }
                public func create(address: String, mailboxVerification: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response {
                    try await self.contract.v3.address.validate.create(Mailgun.API.V3.Address.Validate.Request.CreateQuery(address: address, mailboxVerification: mailboxVerification))
                }
            }

            public struct Private: Sendable {
                let contract: Mailgun.API
                public var validate: Mailgun.Path.V3.Address.Private.Validate { .init(contract: contract) }
                public var parse: Mailgun.Path.V3.Address.Private.Parse { .init(contract: contract) }

                public struct Validate: Sendable {
                    let contract: Mailgun.API
                    public func get(address: String, mailboxVerification: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response {
                        try await self.contract.v3.address.`private`.validate.get(Mailgun.API.V3.Address.Private.Validate.Request.GetQuery(address: address, mailboxVerification: mailboxVerification))
                    }
                    public func create(address: String, mailboxVerification: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response {
                        try await self.contract.v3.address.`private`.validate.create(
                            Mailgun.API.V3.Address.Private.Validate.Request.CreateQuery(address: address, mailboxVerification: mailboxVerification)
                        )
                    }
                }

                public struct Parse: Sendable {
                    let contract: Mailgun.API
                    public func get(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
                        try await self.contract.v3.address.`private`.parse.get(Mailgun.API.V3.Address.Private.Parse.Request.GetQuery(addresses: addresses, syntaxOnly: syntaxOnly))
                    }
                    public func create(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
                        try await self.contract.v3.address.`private`.parse.create(Mailgun.API.V3.Address.Private.Parse.Request.CreateQuery(addresses: addresses, syntaxOnly: syntaxOnly))
                    }
                }
            }

            public struct Parse: Sendable {
                let contract: Mailgun.API
                public func get(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
                    try await self.contract.v3.address.parse.get(Mailgun.API.V3.Address.Parse.Request.GetQuery(addresses: addresses, syntaxOnly: syntaxOnly))
                }
                public func create(addresses: String, syntaxOnly: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse {
                    try await self.contract.v3.address.parse.create(Mailgun.API.V3.Address.Parse.Request.CreateQuery(addresses: addresses, syntaxOnly: syntaxOnly))
                }
            }

            public struct Public: Sendable {
                let contract: Mailgun.API
                public var threshold: Mailgun.Path.V3.Address.Public.Threshold { .init(contract: contract) }

                public struct Threshold: Sendable {
                    let contract: Mailgun.API
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiGetThresholdResp { try await self.contract.v3.address.`public`.threshold.get() }
                }
            }

            public struct Platform: Sendable {
                let contract: Mailgun.API
                public var threshold: Mailgun.Path.V3.Address.Platform.Threshold { .init(contract: contract) }

                public struct Threshold: Sendable {
                    let contract: Mailgun.API
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiGetThresholdResp { try await self.contract.v3.address.platform.threshold.get() }
                }
            }
        }

        public struct ListAddress: Sendable {
            let contract: Mailgun.API
            let listAddress: String
            public var members: Mailgun.Path.V3.ListAddress.Members { .init(contract: contract, listAddress: listAddress) }
            public func memberAddress(_ memberAddress: String) -> Mailgun.Path.V3.ListAddress.MemberAddress { .init(contract: contract, listAddress: listAddress, memberAddress: memberAddress) }
            public func membersJson(members: Mailgun.API.V3.Lists.Request.MembersJsonQuery.Members, upsert: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Reply.MembersJson {
                try await self.contract.v3.lists.membersJson(listAddress: self.listAddress, Mailgun.API.V3.Lists.Request.MembersJsonQuery(members: members, upsert: upsert))
            }
            public func membersCsv(subscribed: Bool? = nil, upsert: Bool? = nil, members: String? = nil) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Reply.MembersCsv {
                try await self.contract.v3.lists.membersCsv(listAddress: self.listAddress, Mailgun.API.V3.Lists.Request.MembersCsv(subscribed: subscribed, upsert: upsert, members: members))
            }
            public func get() async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Reply.Get { try await self.contract.v3.lists.get(listAddress: self.listAddress) }
            public func replace(
                address: String? = nil,
                description: String? = nil,
                name: String? = nil,
                accessLevel: String? = nil,
                replyReference: String? = nil,
                listId: String? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Reply.Replace {
                try await self.contract.v3.lists.replace(
                    listAddress: self.listAddress,
                    Mailgun.API.V3.Lists.Request.Replace(address: address, description: description, name: name, accessLevel: accessLevel, replyReference: replyReference, listId: listId)
                )
            }
            public func delete() async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Reply.Delete { try await self.contract.v3.lists.delete(listAddress: self.listAddress) }

            public struct Members: Sendable {
                let contract: Mailgun.API
                let listAddress: String
                public var pages: Mailgun.Path.V3.ListAddress.Members.Pages { .init(contract: contract, listAddress: listAddress) }
                public func list(address: String? = nil, subscribed: Bool? = nil, limit: Int64? = nil, skip: Int64? = nil) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Members.Reply.List {
                    try await self.contract.v3.lists.members.list(
                        listAddress: self.listAddress,
                        Mailgun.API.V3.Lists.Members.Request.ListQuery(address: address, subscribed: subscribed, limit: limit, skip: skip)
                    )
                }
                public func create(
                    address: String? = nil,
                    name: String? = nil,
                    vars: [String: String]? = nil,
                    subscribed: Bool? = nil,
                    upsert: Bool? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Members.Reply.Create {
                    try await self.contract.v3.lists.members.create(
                        listAddress: self.listAddress,
                        Mailgun.API.V3.Lists.Members.Request.Create(address: address, name: name, vars: vars, subscribed: subscribed, upsert: upsert)
                    )
                }

                public struct Pages: Sendable {
                    let contract: Mailgun.API
                    let listAddress: String
                    public func get(subscribed: Bool? = nil, limit: Int64? = nil, address: String? = nil, page: String? = nil) async throws(Mailgun.Failure) -> Mailgun.PaginateListMemberResponse {
                        try await self.contract.v3.lists.members.pages.get(
                            listAddress: self.listAddress,
                            Mailgun.API.V3.Lists.Members.Pages.Request.GetQuery(subscribed: subscribed, limit: limit, address: address, page: page)
                        )
                    }
                }
            }

            public struct MemberAddress: Sendable {
                let contract: Mailgun.API
                let listAddress: String
                let memberAddress: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.ListMemberResponse {
                    try await self.contract.v3.lists.members.get(listAddress: self.listAddress, memberAddress: self.memberAddress)
                }
                public func replace(
                    address: String? = nil,
                    name: String? = nil,
                    vars: [String: String]? = nil,
                    subscribed: Bool? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Members.Reply.Replace {
                    try await self.contract.v3.lists.members.replace(
                        listAddress: self.listAddress,
                        memberAddress: self.memberAddress,
                        Mailgun.API.V3.Lists.Members.Request.Replace(address: address, name: name, vars: vars, subscribed: subscribed)
                    )
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.API.V3.Lists.Members.Reply.Delete {
                    try await self.contract.v3.lists.members.delete(listAddress: self.listAddress, memberAddress: self.memberAddress)
                }
            }
        }

        public struct List: Sendable {
            let contract: Mailgun.API
            let listId: String
            public var validate: Mailgun.Path.V3.List.Validate { .init(contract: contract, listId: listId) }

            public struct Validate: Sendable {
                let contract: Mailgun.API
                let listId: String
                public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
                    try await self.contract.v3.lists.validate.get(listId: self.listId, Mailgun.API.V3.Lists.Validate.Request.GetHeaders(xMailgunAccountId: xMailgunAccountId))
                }
                public func create(xMailgunAccountId: String) async throws(Mailgun.Failure) -> [String: JSON] {
                    try await self.contract.v3.lists.validate.create(listId: self.listId, Mailgun.API.V3.Lists.Validate.Request.CreateHeaders(xMailgunAccountId: xMailgunAccountId))
                }
                public func delete(xMailgunAccountId: String) async throws(Mailgun.Failure) -> [String: JSON] {
                    try await self.contract.v3.lists.validate.delete(listId: self.listId, Mailgun.API.V3.Lists.Validate.Request.DeleteHeaders(xMailgunAccountId: xMailgunAccountId))
                }
            }
        }

        public struct Item: Sendable {
            let contract: Mailgun.API
            let domainName: String
            public var envelopes: Mailgun.Path.V3.Item.Envelopes { .init(contract: contract, domainName: domainName) }
            public var events: Mailgun.Path.V3.Item.Events { .init(contract: contract, domainName: domainName) }
            public var unsubscribes: Mailgun.Path.V3.Item.Unsubscribes { .init(contract: contract, domainName: domainName) }
            public var bounces: Mailgun.Path.V3.Item.Bounces { .init(contract: contract, domainName: domainName) }
            public var complaints: Mailgun.Path.V3.Item.Complaints { .init(contract: contract, domainName: domainName) }
            public var whitelists: Mailgun.Path.V3.Item.Whitelists { .init(contract: contract, domainName: domainName) }
            public var templates: Mailgun.Path.V3.Item.Templates { .init(contract: contract, domainName: domainName) }
            public func value(_ value: String) -> Mailgun.Path.V3.Item.Value { .init(contract: contract, domainName: domainName, value: value) }
            public func template(_ templateName: String) -> Mailgun.Path.V3.Item.Template { .init(contract: contract, domainName: domainName, templateName: templateName) }
            public func messages(
                from: String,
                to: [String],
                subject: String,
                attachment: [HTTP.Body.Multipart.File] = [],
                inline: [HTTP.Body.Multipart.File] = [],
                cc: [String]? = nil,
                bcc: [String]? = nil,
                text: String? = nil,
                html: String? = nil,
                ampHtml: String? = nil,
                template: String? = nil,
                tVersion: String? = nil,
                tText: String? = nil,
                tVariables: String? = nil,
                oTag: [String]? = nil,
                oDkim: Mailgun.API.V3.Request.Messages.Values.ODkim? = nil,
                oSecondaryDkim: String? = nil,
                oSecondaryDkimPublic: String? = nil,
                oDeliverytime: String? = nil,
                oDeliverWithin: String? = nil,
                oDeliverytimeOptimizePeriod: String? = nil,
                oTimeZoneLocalize: String? = nil,
                oTestmode: String? = nil,
                oTracking: Mailgun.API.V3.Request.Messages.Values.OTracking? = nil,
                oTrackingClicks: Mailgun.API.V3.Request.Messages.Values.OTrackingClicks? = nil,
                oTrackingOpens: Mailgun.API.V3.Request.Messages.Values.OTrackingOpens? = nil,
                oRequireTls: Mailgun.API.V3.Request.Messages.Values.ORequireTls? = nil,
                oSkipVerification: Mailgun.API.V3.Request.Messages.Values.OSkipVerification? = nil,
                oSendingIp: String? = nil,
                oSendingIpPool: String? = nil,
                oTrackingPixelLocationTop: Mailgun.API.V3.Request.Messages.Values.OTrackingPixelLocationTop? = nil,
                oArchiveTo: String? = nil,
                oSuppressHeaders: String? = nil,
                recipientVariables: String? = nil,
                headers: [String: String] = [:],
                variables: [String: String] = [:]
            ) async throws(Mailgun.Failure) -> Mailgun.Queued {
                try await self.contract.v3.messages(
                    domainName: self.domainName,
                    Mailgun.API.V3.Request.Messages(
                        from: from,
                        to: to,
                        subject: subject,
                        attachment: attachment,
                        inline: inline,
                        cc: cc,
                        bcc: bcc,
                        text: text,
                        html: html,
                        ampHtml: ampHtml,
                        template: template,
                        tVersion: tVersion,
                        tText: tText,
                        tVariables: tVariables,
                        oTag: oTag,
                        oDkim: oDkim,
                        oSecondaryDkim: oSecondaryDkim,
                        oSecondaryDkimPublic: oSecondaryDkimPublic,
                        oDeliverytime: oDeliverytime,
                        oDeliverWithin: oDeliverWithin,
                        oDeliverytimeOptimizePeriod: oDeliverytimeOptimizePeriod,
                        oTimeZoneLocalize: oTimeZoneLocalize,
                        oTestmode: oTestmode,
                        oTracking: oTracking,
                        oTrackingClicks: oTrackingClicks,
                        oTrackingOpens: oTrackingOpens,
                        oRequireTls: oRequireTls,
                        oSkipVerification: oSkipVerification,
                        oSendingIp: oSendingIp,
                        oSendingIpPool: oSendingIpPool,
                        oTrackingPixelLocationTop: oTrackingPixelLocationTop,
                        oArchiveTo: oArchiveTo,
                        oSuppressHeaders: oSuppressHeaders,
                        recipientVariables: recipientVariables,
                        headers: headers,
                        variables: variables
                    )
                )
            }
            public func messagesMime(
                message: HTTP.Body.Multipart.File,
                to: [String],
                template: String? = nil,
                tVersion: String? = nil,
                tText: String? = nil,
                tVariables: String? = nil,
                oTag: [String]? = nil,
                oDkim: Mailgun.API.V3.Request.MessagesMime.Values.ODkim? = nil,
                oSecondaryDkim: String? = nil,
                oSecondaryDkimPublic: String? = nil,
                oDeliverytime: String? = nil,
                oDeliverWithin: String? = nil,
                oDeliverytimeOptimizePeriod: String? = nil,
                oTimeZoneLocalize: String? = nil,
                oTestmode: String? = nil,
                oTracking: Mailgun.API.V3.Request.MessagesMime.Values.OTracking? = nil,
                oTrackingClicks: Mailgun.API.V3.Request.MessagesMime.Values.OTrackingClicks? = nil,
                oTrackingOpens: Mailgun.API.V3.Request.MessagesMime.Values.OTrackingOpens? = nil,
                oRequireTls: Mailgun.API.V3.Request.MessagesMime.Values.ORequireTls? = nil,
                oSkipVerification: Mailgun.API.V3.Request.MessagesMime.Values.OSkipVerification? = nil,
                oSendingIp: String? = nil,
                oSendingIpPool: String? = nil,
                oTrackingPixelLocationTop: Mailgun.API.V3.Request.MessagesMime.Values.OTrackingPixelLocationTop? = nil,
                oArchiveTo: String? = nil,
                oSuppressHeaders: String? = nil,
                recipientVariables: String? = nil,
                headers: [String: String] = [:],
                variables: [String: String] = [:]
            ) async throws(Mailgun.Failure) -> Mailgun.Queued {
                try await self.contract.v3.messagesMime(
                    domainName: self.domainName,
                    Mailgun.API.V3.Request.MessagesMime(
                        message: message,
                        to: to,
                        template: template,
                        tVersion: tVersion,
                        tText: tText,
                        tVariables: tVariables,
                        oTag: oTag,
                        oDkim: oDkim,
                        oSecondaryDkim: oSecondaryDkim,
                        oSecondaryDkimPublic: oSecondaryDkimPublic,
                        oDeliverytime: oDeliverytime,
                        oDeliverWithin: oDeliverWithin,
                        oDeliverytimeOptimizePeriod: oDeliverytimeOptimizePeriod,
                        oTimeZoneLocalize: oTimeZoneLocalize,
                        oTestmode: oTestmode,
                        oTracking: oTracking,
                        oTrackingClicks: oTrackingClicks,
                        oTrackingOpens: oTrackingOpens,
                        oRequireTls: oRequireTls,
                        oSkipVerification: oSkipVerification,
                        oSendingIp: oSendingIp,
                        oSendingIpPool: oSendingIpPool,
                        oTrackingPixelLocationTop: oTrackingPixelLocationTop,
                        oArchiveTo: oArchiveTo,
                        oSuppressHeaders: oSuppressHeaders,
                        recipientVariables: recipientVariables,
                        headers: headers,
                        variables: variables
                    )
                )
            }

            public struct Envelopes: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.envelopes.delete(domainName: self.domainName) }
            }

            public struct Events: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public func get(
                    begin: String? = nil,
                    end: String? = nil,
                    ascending: Mailgun.API.V3.Events.Request.GetQuery.Ascending? = nil,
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
                    severity: Mailgun.API.V3.Events.Request.GetQuery.Severity? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.API.V3.Events.Reply.Get {
                    try await self.contract.v3.events.get(
                        domainName: self.domainName,
                        Mailgun.API.V3.Events.Request.GetQuery(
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

            public struct Unsubscribes: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public var `import`: Mailgun.Path.V3.Item.Unsubscribes.Import { .init(contract: contract, domainName: domainName) }
                public func callAsFunction(_ address: String) -> Mailgun.Path.V3.Item.Unsubscribes.Item { .init(contract: contract, domainName: domainName, address: address) }
                public func list(limit: Int64? = nil, page: String? = nil, address: String? = nil, term: String? = nil) async throws(Mailgun.Failure) -> Mailgun.UnsubscribePage {
                    try await self.contract.v3.unsubscribes.list(domainName: self.domainName, Mailgun.API.V3.Unsubscribes.Request.ListQuery(limit: limit, page: page, address: address, term: term))
                }
                public func create(_ request: [Mailgun.Unsubscribe]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.unsubscribes.create(domainName: self.domainName, request)
                }
                public func clear() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.unsubscribes.clear(domainName: self.domainName) }

                public struct Import: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    public func create(file: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.unsubscribes.`import`.create(domainName: self.domainName, Mailgun.API.V3.Unsubscribes.Import.Request.Create(file: file))
                    }
                }

                public struct Item: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let address: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.Unsubscribe { try await self.contract.v3.unsubscribes.get(domainName: self.domainName, address: self.address) }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.Removal { try await self.contract.v3.unsubscribes.delete(domainName: self.domainName, address: self.address) }
                }
            }

            public struct Bounces: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public var `import`: Mailgun.Path.V3.Item.Bounces.Import { .init(contract: contract, domainName: domainName) }
                public func callAsFunction(_ address: String) -> Mailgun.Path.V3.Item.Bounces.Item { .init(contract: contract, domainName: domainName, address: address) }
                public func list(limit: Int64? = nil, page: String? = nil, term: String? = nil) async throws(Mailgun.Failure) -> Mailgun.BouncePage {
                    try await self.contract.v3.bounces.list(domainName: self.domainName, Mailgun.API.V3.Bounces.Request.ListQuery(limit: limit, page: page, term: term))
                }
                public func create(_ request: [Mailgun.Bounce]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.bounces.create(domainName: self.domainName, request)
                }
                public func clear() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.bounces.clear(domainName: self.domainName) }

                public struct Import: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    public func create(file: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.bounces.`import`.create(domainName: self.domainName, Mailgun.API.V3.Bounces.Import.Request.Create(file: file))
                    }
                }

                public struct Item: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let address: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.Bounce { try await self.contract.v3.bounces.get(domainName: self.domainName, address: self.address) }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.Removal { try await self.contract.v3.bounces.delete(domainName: self.domainName, address: self.address) }
                }
            }

            public struct Complaints: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public var `import`: Mailgun.Path.V3.Item.Complaints.Import { .init(contract: contract, domainName: domainName) }
                public func callAsFunction(_ address: String) -> Mailgun.Path.V3.Item.Complaints.Item { .init(contract: contract, domainName: domainName, address: address) }
                public func list(limit: Int64? = nil, page: String? = nil, address: String? = nil, term: String? = nil) async throws(Mailgun.Failure) -> Mailgun.ComplaintPage {
                    try await self.contract.v3.complaints.list(domainName: self.domainName, Mailgun.API.V3.Complaints.Request.ListQuery(limit: limit, page: page, address: address, term: term))
                }
                public func create(_ request: [Mailgun.Complaint]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.complaints.create(domainName: self.domainName, request)
                }
                public func clear() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.complaints.clear(domainName: self.domainName) }

                public struct Import: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    public func create(file: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.complaints.`import`.create(domainName: self.domainName, Mailgun.API.V3.Complaints.Import.Request.Create(file: file))
                    }
                }

                public struct Item: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let address: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.Complaint { try await self.contract.v3.complaints.get(domainName: self.domainName, address: self.address) }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.Removal { try await self.contract.v3.complaints.delete(domainName: self.domainName, address: self.address) }
                }
            }

            public struct Whitelists: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public var `import`: Mailgun.Path.V3.Item.Whitelists.Import { .init(contract: contract, domainName: domainName) }
                public func get(
                    address: String,
                    term: String,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiGetWhitelistPaginationResponse {
                    try await self.contract.v3.whitelists.get(
                        domainName: self.domainName,
                        Mailgun.API.V3.Whitelists.Request.GetDomainNameQueryQuery(address: address, term: term, limit: limit, page: page)
                    )
                }
                public func create(address: String, domain: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiInsertWhitelistRecordResponse {
                    try await self.contract.v3.whitelists.create(domainName: self.domainName, Mailgun.API.V3.Whitelists.Request.Create(address: address, domain: domain))
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.whitelists.delete(domainName: self.domainName) }

                public struct Import: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    public func create(file: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                        try await self.contract.v3.whitelists.`import`.create(domainName: self.domainName, Mailgun.API.V3.Whitelists.Import.Request.Create(file: file))
                    }
                }
            }

            public struct Templates: Sendable {
                let contract: Mailgun.API
                let domainName: String
                public func get(
                    page: Mailgun.API.V3.Templates.Request.GetDomainNameQueryQuery.Page? = nil,
                    limit: Int64? = nil,
                    p: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse {
                    try await self.contract.v3.templates.get(domainName: self.domainName, Mailgun.API.V3.Templates.Request.GetDomainNameQueryQuery(page: page, limit: limit, p: p))
                }
                public func create(
                    name: String,
                    description: String? = nil,
                    createdBy: String? = nil,
                    template: String? = nil,
                    tag: String? = nil,
                    comment: String? = nil,
                    headers: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse {
                    try await self.contract.v3.templates.create(
                        domainName: self.domainName,
                        Mailgun.API.V3.Templates.Request.Create(name: name, description: description, createdBy: createdBy, template: template, tag: tag, comment: comment, headers: headers)
                    )
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.templates.delete(domainName: self.domainName) }
            }

            public struct Value: Sendable {
                let contract: Mailgun.API
                let domainName: String
                let value: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookModelWhitelist {
                    try await self.contract.v3.whitelists.get(domainName: self.domainName, value: self.value)
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBlackbookApiDeleteWhitelistRecordResponse {
                    try await self.contract.v3.whitelists.delete(domainName: self.domainName, value: self.value)
                }
            }

            public struct Template: Sendable {
                let contract: Mailgun.API
                let domainName: String
                let templateName: String
                public var versions: Mailgun.Path.V3.Item.Template.Versions { .init(contract: contract, domainName: domainName, templateName: templateName) }
                public var copy: Mailgun.Path.V3.Item.Template.Copy { .init(contract: contract, domainName: domainName, templateName: templateName) }
                public var rename: Mailgun.Path.V3.Item.Template.Rename { .init(contract: contract, domainName: domainName, templateName: templateName) }
                public func version(_ versionName: String) -> Mailgun.Path.V3.Item.Template.Version {
                    .init(contract: contract, domainName: domainName, templateName: templateName, versionName: versionName)
                }
                public func newTemplate(_ newTemplateName: String) -> Mailgun.Path.V3.Item.Template.NewTemplate {
                    .init(contract: contract, domainName: domainName, templateName: templateName, newTemplateName: newTemplateName)
                }
                public func get(active: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
                    try await self.contract.v3.templates.get(
                        domainName: self.domainName,
                        templateName: self.templateName,
                        Mailgun.API.V3.Templates.Request.GetDomainNameTemplateNameQuery(active: active)
                    )
                }
                public func replace(description: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                    try await self.contract.v3.templates.replace(domainName: self.domainName, templateName: self.templateName, Mailgun.API.V3.Templates.Request.Replace(description: description))
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                    try await self.contract.v3.templates.delete(domainName: self.domainName, templateName: self.templateName)
                }

                public struct Versions: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let templateName: String
                    public func get(
                        page: Mailgun.API.V3.Templates.Versions.Request.GetDomainNameTemplateNameQueryQuery.Page? = nil,
                        limit: Int64? = nil,
                        p: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetVersionsPageResponse {
                        try await self.contract.v3.templates.versions.get(
                            domainName: self.domainName,
                            templateName: self.templateName,
                            Mailgun.API.V3.Templates.Versions.Request.GetDomainNameTemplateNameQueryQuery(page: page, limit: limit, p: p)
                        )
                    }
                    public func create(
                        template: String,
                        tag: String,
                        comment: String? = nil,
                        active: String? = nil,
                        headers: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse {
                        try await self.contract.v3.templates.versions.create(
                            domainName: self.domainName,
                            templateName: self.templateName,
                            Mailgun.API.V3.Templates.Versions.Request.Create(template: template, tag: tag, comment: comment, active: active, headers: headers)
                        )
                    }
                }

                public struct Copy: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let templateName: String
                    public func replace(
                        requests: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest],
                        sourceVersions: [String]? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiTemplateCopyResponse {
                        try await self.contract.v3.templates.copy.replace(
                            domainName: self.domainName,
                            templateName: self.templateName,
                            Mailgun.API.V3.Templates.Copy.Request.Replace(requests: requests, sourceVersions: sourceVersions)
                        )
                    }
                }

                public struct Rename: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let templateName: String
                }

                public struct Version: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let templateName: String
                    let versionName: String
                    public var copy: Mailgun.Path.V3.Item.Template.Version.Copy { .init(contract: contract, domainName: domainName, templateName: templateName, versionName: versionName) }
                    public func newVersion(_ newVersionName: String) -> Mailgun.Path.V3.Item.Template.Version.NewVersion {
                        .init(contract: contract, domainName: domainName, templateName: templateName, versionName: versionName, newVersionName: newVersionName)
                    }
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
                        try await self.contract.v3.templates.versions.get(domainName: self.domainName, templateName: self.templateName, versionName: self.versionName)
                    }
                    public func replace(
                        template: String? = nil,
                        comment: String? = nil,
                        active: String? = nil,
                        headers: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                        try await self.contract.v3.templates.versions.replace(
                            domainName: self.domainName,
                            templateName: self.templateName,
                            versionName: self.versionName,
                            Mailgun.API.V3.Templates.Versions.Request.Replace(template: template, comment: comment, active: active, headers: headers)
                        )
                    }
                    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                        try await self.contract.v3.templates.versions.delete(domainName: self.domainName, templateName: self.templateName, versionName: self.versionName)
                    }

                    public struct Copy: Sendable {
                        let contract: Mailgun.API
                        let domainName: String
                        let templateName: String
                        let versionName: String
                    }

                    public struct NewVersion: Sendable {
                        let contract: Mailgun.API
                        let domainName: String
                        let templateName: String
                        let versionName: String
                        let newVersionName: String
                        public func replace(comment: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiVersionCopyResponse {
                            try await self.contract.v3.templates.versions.copy.replace(
                                domainName: self.domainName,
                                templateName: self.templateName,
                                versionName: self.versionName,
                                newVersionName: self.newVersionName,
                                Mailgun.API.V3.Templates.Versions.Copy.Request.ReplaceQuery(comment: comment)
                            )
                        }
                    }
                }

                public struct NewTemplate: Sendable {
                    let contract: Mailgun.API
                    let domainName: String
                    let templateName: String
                    let newTemplateName: String
                    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                        try await self.contract.v3.templates.rename.replace(domainName: self.domainName, templateName: self.templateName, newTemplateName: self.newTemplateName)
                    }
                }
            }
        }

        public struct ItemStep: Sendable {
            let contract: Mailgun.API
            let domain: String
            public var tags: Mailgun.Path.V3.ItemStep.Tags { .init(contract: contract, domain: domain) }
            public var tag: Mailgun.Path.V3.ItemStep.Tag { .init(contract: contract, domain: domain) }
            public var stats: Mailgun.Path.V3.ItemStep.Stats { .init(contract: contract, domain: domain) }
            public var aggregates: Mailgun.Path.V3.ItemStep.Aggregates { .init(contract: contract, domain: domain) }

            public struct Tags: Sendable {
                let contract: Mailgun.API
                let domain: String
                public func get(page: String? = nil, limit: Int64? = nil, tag: String? = nil, prefix: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiTagListResponse {
                    try await self.contract.v3.tags.get(domain: self.domain, Mailgun.API.V3.Tags.Request.GetQuery(page: page, limit: limit, tag: tag, prefix: prefix))
                }
            }

            public struct Tag: Sendable {
                let contract: Mailgun.API
                let domain: String
                public var stats: Mailgun.Path.V3.ItemStep.Tag.Stats { .init(contract: contract, domain: domain) }
                public func get(tag: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutModelTagsTagItem {
                    try await self.contract.v3.tag.get(domain: self.domain, Mailgun.API.V3.Tag.Request.GetQuery(tag: tag))
                }
                public func replace(tag: String, description: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.tag.replace(domain: self.domain, Mailgun.API.V3.Tag.Request.ReplaceQuery(tag: tag, description: description))
                }
                public func delete(tag: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
                    try await self.contract.v3.tag.delete(domain: self.domain, Mailgun.API.V3.Tag.Request.DeleteQuery(tag: tag))
                }

                public struct Stats: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public var aggregates: Mailgun.Path.V3.ItemStep.Tag.Stats.Aggregates { .init(contract: contract, domain: domain) }
                    public func get(
                        event: String,
                        tag: String,
                        start: String? = nil,
                        end: String? = nil,
                        resolution: String? = nil,
                        duration: String? = nil,
                        provider: String? = nil,
                        device: String? = nil,
                        country: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
                        try await self.contract.v3.tag.stats.get(
                            domain: self.domain,
                            Mailgun.API.V3.Tag.Stats.Request.GetQuery(
                                event: event,
                                tag: tag,
                                start: start,
                                end: end,
                                resolution: resolution,
                                duration: duration,
                                provider: provider,
                                device: device,
                                country: country
                            )
                        )
                    }

                    public struct Aggregates: Sendable {
                        let contract: Mailgun.API
                        let domain: String
                        public func get(tag: String, type: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiTagAggregateResponse {
                            try await self.contract.v3.tag.stats.aggregates.get(domain: self.domain, Mailgun.API.V3.Tag.Stats.Aggregates.Request.GetQuery(tag: tag, type: type))
                        }
                    }
                }
            }

            public struct Stats: Sendable {
                let contract: Mailgun.API
                let domain: String
                public var total: Mailgun.Path.V3.ItemStep.Stats.Total { .init(contract: contract, domain: domain) }

                public struct Total: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public func get(
                        event: String,
                        start: String? = nil,
                        end: String? = nil,
                        resolution: String? = nil,
                        duration: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
                        try await self.contract.v3.stats.total.get(
                            domain: self.domain,
                            Mailgun.API.V3.Stats.Total.Request.GetDomainQuery(event: event, start: start, end: end, resolution: resolution, duration: duration)
                        )
                    }
                }
            }

            public struct Aggregates: Sendable {
                let contract: Mailgun.API
                let domain: String
                public var providers: Mailgun.Path.V3.ItemStep.Aggregates.Providers { .init(contract: contract, domain: domain) }
                public var devices: Mailgun.Path.V3.ItemStep.Aggregates.Devices { .init(contract: contract, domain: domain) }
                public var countries: Mailgun.Path.V3.ItemStep.Aggregates.Countries { .init(contract: contract, domain: domain) }

                public struct Providers: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiProvidersAggregateResponse {
                        try await self.contract.v3.aggregates.providers.get(domain: self.domain)
                    }
                }

                public struct Devices: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiDevicesAggregateResponse {
                        try await self.contract.v3.aggregates.devices.get(domain: self.domain)
                    }
                }

                public struct Countries: Sendable {
                    let contract: Mailgun.API
                    let domain: String
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiCountriesAggregateResponse {
                        try await self.contract.v3.aggregates.countries.get(domain: self.domain)
                    }
                }
            }
        }
    }
}
