public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import JSON

extension Mailgun.Path {
    public struct V4: Sendable {
        let contract: Mailgun.API
        public var domains: Mailgun.Path.V4.Domains { .init(contract: contract) }
        public var templates: Mailgun.Path.V4.Templates { .init(contract: contract) }
        public var address: Mailgun.Path.V4.Address { .init(contract: contract) }
        public func domain(_ domain: String) -> Mailgun.Path.V4.Domain { .init(contract: contract, domain: domain) }
        public func authority(_ authorityName: String) -> Mailgun.Path.V4.Authority { .init(contract: contract, authorityName: authorityName) }
        public func template(_ templateName: String) -> Mailgun.Path.V4.Template { .init(contract: contract, templateName: templateName) }

        public struct Domains: Sendable {
            let contract: Mailgun.API
            public func callAsFunction(_ name: String) -> Mailgun.Path.V4.Domains.Item { .init(contract: contract, name: name) }
            public func list(
                limit: Int64? = nil,
                skip: Int64? = nil,
                state: String? = nil,
                sort: String? = nil,
                authority: String? = nil,
                search: String? = nil,
                includeSubaccounts: Bool? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiListDomainResponse {
                try await self.contract.v4.domains.list(
                    Mailgun.API.V4.Domains.Request.ListQuery(limit: limit, skip: skip, state: state, sort: sort, authority: authority, search: search, includeSubaccounts: includeSubaccounts)
                )
            }
            public func create(
                name: String,
                archiveTo: String? = nil,
                dkimHostName: String? = nil,
                dkimKeySize: String? = nil,
                dkimSelector: String? = nil,
                encryptIncomingMessage: Bool? = nil,
                forceDkimAuthority: Bool? = nil,
                forceRootDkimHost: Bool? = nil,
                wildcard: Bool? = nil,
                poolId: String? = nil,
                ips: String? = nil,
                requireTls: Bool? = nil,
                skipVerification: Bool? = nil,
                spamAction: String? = nil,
                smtpPassword: String? = nil,
                useAutomaticSenderSecurity: Bool? = nil,
                webhooksRedactPii: Bool? = nil,
                webPrefix: String? = nil,
                webScheme: String? = nil,
                messageTtl: Int64? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainResp {
                try await self.contract.v4.domains.create(
                    Mailgun.API.V4.Domains.Request.Create(
                        name: name,
                        archiveTo: archiveTo,
                        dkimHostName: dkimHostName,
                        dkimKeySize: dkimKeySize,
                        dkimSelector: dkimSelector,
                        encryptIncomingMessage: encryptIncomingMessage,
                        forceDkimAuthority: forceDkimAuthority,
                        forceRootDkimHost: forceRootDkimHost,
                        wildcard: wildcard,
                        poolId: poolId,
                        ips: ips,
                        requireTls: requireTls,
                        skipVerification: skipVerification,
                        spamAction: spamAction,
                        smtpPassword: smtpPassword,
                        useAutomaticSenderSecurity: useAutomaticSenderSecurity,
                        webhooksRedactPii: webhooksRedactPii,
                        webPrefix: webPrefix,
                        webScheme: webScheme,
                        messageTtl: messageTtl
                    )
                )
            }

            public struct Item: Sendable {
                let contract: Mailgun.API
                let name: String
                public var verify: Mailgun.Path.V4.Domains.Item.Verify { .init(contract: contract, name: name) }
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiFindDomainByNameResp { try await self.contract.v4.domains.get(name: self.name) }
                public func replace(
                    archiveTo: String? = nil,
                    mailfromHost: String? = nil,
                    messageTtl: Int64? = nil,
                    requireTls: Bool? = nil,
                    skipVerification: Bool? = nil,
                    smtpPassword: String? = nil,
                    spamAction: String? = nil,
                    useAutomaticSenderSecurity: Bool? = nil,
                    webhooksRedactPii: Bool? = nil,
                    webScheme: String? = nil,
                    webPrefix: String? = nil,
                    wildcard: Bool? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainResp {
                    try await self.contract.v4.domains.replace(
                        name: self.name,
                        Mailgun.API.V4.Domains.Request.Replace(
                            archiveTo: archiveTo,
                            mailfromHost: mailfromHost,
                            messageTtl: messageTtl,
                            requireTls: requireTls,
                            skipVerification: skipVerification,
                            smtpPassword: smtpPassword,
                            spamAction: spamAction,
                            useAutomaticSenderSecurity: useAutomaticSenderSecurity,
                            webhooksRedactPii: webhooksRedactPii,
                            webScheme: webScheme,
                            webPrefix: webPrefix,
                            wildcard: wildcard
                        )
                    )
                }

                public struct Verify: Sendable {
                    let contract: Mailgun.API
                    let name: String
                    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiVerifyDomainResponse {
                        try await self.contract.v4.domains.verify.replace(name: self.name)
                    }
                }
            }
        }

        public struct Templates: Sendable {
            let contract: Mailgun.API
            public func get(
                page: Mailgun.API.V4.Templates.Request.GetQueryQuery.Page? = nil,
                limit: Int64? = nil,
                p: String? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetPageResponse {
                try await self.contract.v4.templates.get(Mailgun.API.V4.Templates.Request.GetQueryQuery(page: page, limit: limit, p: p))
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
                try await self.contract.v4.templates.create(
                    Mailgun.API.V4.Templates.Request.Create(name: name, description: description, createdBy: createdBy, template: template, tag: tag, comment: comment, headers: headers)
                )
            }
            public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v4.templates.delete() }
        }

        public struct Address: Sendable {
            let contract: Mailgun.API
            public var validate: Mailgun.Path.V4.Address.Validate { .init(contract: contract) }

            public struct Validate: Sendable {
                let contract: Mailgun.API
                public var bulk: Mailgun.Path.V4.Address.Validate.Bulk { .init(contract: contract) }
                public var preview: Mailgun.Path.V4.Address.Validate.Preview { .init(contract: contract) }
                public var jobs: Mailgun.Path.V4.Address.Validate.Jobs { .init(contract: contract) }
                public func get(address: String, providerLookup: Bool? = nil) async throws(Mailgun.Failure) -> Mailgun.Validation {
                    try await self.contract.v4.address.validate.get(Mailgun.API.V4.Address.Validate.Request.GetQuery(address: address, providerLookup: providerLookup))
                }

                public struct Bulk: Sendable {
                    let contract: Mailgun.API
                    public func callAsFunction(_ listId: String) -> Mailgun.Path.V4.Address.Validate.Bulk.Item { .init(contract: contract, listId: listId) }
                    public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
                        try await self.contract.v4.address.validate.bulk.get(Mailgun.API.V4.Address.Validate.Bulk.Request.GetHeadersHeaders(xMailgunAccountId: xMailgunAccountId))
                    }
                    public func options(xMailgunAccountId: String) async throws(Mailgun.Failure) {
                        try await self.contract.v4.address.validate.bulk.options(Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsHeadersHeaders(xMailgunAccountId: xMailgunAccountId))
                    }

                    public struct Item: Sendable {
                        let contract: Mailgun.API
                        let listId: String
                        public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
                            try await self.contract.v4.address.validate.bulk.get(
                                listId: self.listId,
                                Mailgun.API.V4.Address.Validate.Bulk.Request.GetListIdHeaders(xMailgunAccountId: xMailgunAccountId)
                            )
                        }
                        public func update(file: HTTP.Body.Multipart.File) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiBulkPostResponse {
                            try await self.contract.v4.address.validate.bulk.update(listId: self.listId, Mailgun.API.V4.Address.Validate.Bulk.Request.Update(file: file))
                        }
                        public func delete(xMailgunAccountId: String) async throws(Mailgun.Failure) -> [String: JSON] {
                            try await self.contract.v4.address.validate.bulk.delete(
                                listId: self.listId,
                                Mailgun.API.V4.Address.Validate.Bulk.Request.DeleteHeaders(xMailgunAccountId: xMailgunAccountId)
                            )
                        }
                        public func options(xMailgunAccountId: String) async throws(Mailgun.Failure) {
                            try await self.contract.v4.address.validate.bulk.options(
                                listId: self.listId,
                                Mailgun.API.V4.Address.Validate.Bulk.Request.OptionsListIdHeaders(xMailgunAccountId: xMailgunAccountId)
                            )
                        }
                    }
                }

                public struct Preview: Sendable {
                    let contract: Mailgun.API
                    public func callAsFunction(_ listId: String) -> Mailgun.Path.V4.Address.Validate.Preview.Item { .init(contract: contract, listId: listId) }
                    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiListPreviewResponse { try await self.contract.v4.address.validate.preview.get() }

                    public struct Item: Sendable {
                        let contract: Mailgun.API
                        let listId: String
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsModelsPreview {
                            try await self.contract.v4.address.validate.preview.get(listId: self.listId)
                        }
                        public func update() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse {
                            try await self.contract.v4.address.validate.preview.update(listId: self.listId)
                        }
                        public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse {
                            try await self.contract.v4.address.validate.preview.replace(listId: self.listId)
                        }
                        public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsApiPreviewPostResponse {
                            try await self.contract.v4.address.validate.preview.delete(listId: self.listId)
                        }
                    }
                }

                public struct Jobs: Sendable {
                    let contract: Mailgun.API
                    public func get(xMailgunAccountId: String) async throws(Mailgun.Failure) -> Mailgun.GetResponse {
                        try await self.contract.v4.address.validate.jobs.get(Mailgun.API.V4.Address.Validate.Jobs.Request.GetHeaders(xMailgunAccountId: xMailgunAccountId))
                    }
                }
            }
        }

        public struct Domain: Sendable {
            let contract: Mailgun.API
            let domain: String
            public var webhooks: Mailgun.Path.V4.Domain.Webhooks { .init(contract: contract, domain: domain) }

            public struct Webhooks: Sendable {
                let contract: Mailgun.API
                let domain: String
                public func create(
                    url: String,
                    eventTypes: Mailgun.API.V4.Domains.Webhooks.Request.Create.EventTypes
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
                    try await self.contract.v4.domains.webhooks.create(domain: self.domain, Mailgun.API.V4.Domains.Webhooks.Request.Create(url: url, eventTypes: eventTypes))
                }
                public func replace(
                    url: String,
                    eventTypes: Mailgun.API.V4.Domains.Webhooks.Request.Replace.EventTypes
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
                    try await self.contract.v4.domains.webhooks.replace(domain: self.domain, Mailgun.API.V4.Domains.Webhooks.Request.Replace(url: url, eventTypes: eventTypes))
                }
                public func delete(url: [String]) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
                    try await self.contract.v4.domains.webhooks.delete(domain: self.domain, Mailgun.API.V4.Domains.Webhooks.Request.DeleteQuery(url: url))
                }
            }
        }

        public struct Authority: Sendable {
            let contract: Mailgun.API
            let authorityName: String
            public var keys: Mailgun.Path.V4.Authority.Keys { .init(contract: contract, authorityName: authorityName) }
            public func selector(_ selector: String) -> Mailgun.Path.V4.Authority.Selector { .init(contract: contract, authorityName: authorityName, selector: selector) }

            public struct Keys: Sendable {
                let contract: Mailgun.API
                let authorityName: String
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAuthorityKeysResponse {
                    try await self.contract.v4.domains.keys.get(authorityName: self.authorityName)
                }
            }

            public struct Selector: Sendable {
                let contract: Mailgun.API
                let authorityName: String
                let selector: String
                public var activate: Mailgun.Path.V4.Authority.Selector.Activate { .init(contract: contract, authorityName: authorityName, selector: selector) }
                public var deactivate: Mailgun.Path.V4.Authority.Selector.Deactivate { .init(contract: contract, authorityName: authorityName, selector: selector) }

                public struct Activate: Sendable {
                    let contract: Mailgun.API
                    let authorityName: String
                    let selector: String
                    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainKeyResp {
                        try await self.contract.v4.domains.keys.activate.replace(authorityName: self.authorityName, selector: self.selector)
                    }
                }

                public struct Deactivate: Sendable {
                    let contract: Mailgun.API
                    let authorityName: String
                    let selector: String
                    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainKeyResp {
                        try await self.contract.v4.domains.keys.deactivate.replace(authorityName: self.authorityName, selector: self.selector)
                    }
                }
            }
        }

        public struct Template: Sendable {
            let contract: Mailgun.API
            let templateName: String
            public var versions: Mailgun.Path.V4.Template.Versions { .init(contract: contract, templateName: templateName) }
            public var copy: Mailgun.Path.V4.Template.Copy { .init(contract: contract, templateName: templateName) }
            public var rename: Mailgun.Path.V4.Template.Rename { .init(contract: contract, templateName: templateName) }
            public func version(_ versionName: String) -> Mailgun.Path.V4.Template.Version { .init(contract: contract, templateName: templateName, versionName: versionName) }
            public func newTemplate(_ newTemplateName: String) -> Mailgun.Path.V4.Template.NewTemplate { .init(contract: contract, templateName: templateName, newTemplateName: newTemplateName) }
            public func get(active: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
                try await self.contract.v4.templates.get(templateName: self.templateName, Mailgun.API.V4.Templates.Request.GetTemplateNameQuery(active: active))
            }
            public func replace(description: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                try await self.contract.v4.templates.replace(templateName: self.templateName, Mailgun.API.V4.Templates.Request.Replace(description: description))
            }
            public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                try await self.contract.v4.templates.delete(templateName: self.templateName)
            }

            public struct Versions: Sendable {
                let contract: Mailgun.API
                let templateName: String
                public func get(
                    page: Mailgun.API.V4.Templates.Versions.Request.GetTemplateNameQueryQuery.Page? = nil,
                    limit: Int64? = nil,
                    p: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetVersionsPageResponse {
                    try await self.contract.v4.templates.versions.get(
                        templateName: self.templateName,
                        Mailgun.API.V4.Templates.Versions.Request.GetTemplateNameQueryQuery(page: page, limit: limit, p: p)
                    )
                }
                public func create(
                    template: String,
                    tag: String,
                    comment: String? = nil,
                    active: String? = nil,
                    headers: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiCreateTemplateOrVersionResponse {
                    try await self.contract.v4.templates.versions.create(
                        templateName: self.templateName,
                        Mailgun.API.V4.Templates.Versions.Request.Create(template: template, tag: tag, comment: comment, active: active, headers: headers)
                    )
                }
            }

            public struct Copy: Sendable {
                let contract: Mailgun.API
                let templateName: String
                public func replace(
                    requests: [Mailgun.GithubComMailgunTempleHttpapiTemplateCopyRequest],
                    sourceVersions: [String]? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiTemplateCopyResponse {
                    try await self.contract.v4.templates.copy.replace(
                        templateName: self.templateName,
                        Mailgun.API.V4.Templates.Copy.Request.Replace(requests: requests, sourceVersions: sourceVersions)
                    )
                }
            }

            public struct Rename: Sendable {
                let contract: Mailgun.API
                let templateName: String
            }

            public struct Version: Sendable {
                let contract: Mailgun.API
                let templateName: String
                let versionName: String
                public var copy: Mailgun.Path.V4.Template.Version.Copy { .init(contract: contract, templateName: templateName, versionName: versionName) }
                public func newVersion(_ newVersionName: String) -> Mailgun.Path.V4.Template.Version.NewVersion {
                    .init(contract: contract, templateName: templateName, versionName: versionName, newVersionName: newVersionName)
                }
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiGetTemplateOrVersionResponse {
                    try await self.contract.v4.templates.versions.get(templateName: self.templateName, versionName: self.versionName)
                }
                public func replace(
                    template: String? = nil,
                    comment: String? = nil,
                    active: String? = nil,
                    headers: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                    try await self.contract.v4.templates.versions.replace(
                        templateName: self.templateName,
                        versionName: self.versionName,
                        Mailgun.API.V4.Templates.Versions.Request.Replace(template: template, comment: comment, active: active, headers: headers)
                    )
                }
                public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                    try await self.contract.v4.templates.versions.delete(templateName: self.templateName, versionName: self.versionName)
                }

                public struct Copy: Sendable {
                    let contract: Mailgun.API
                    let templateName: String
                    let versionName: String
                }

                public struct NewVersion: Sendable {
                    let contract: Mailgun.API
                    let templateName: String
                    let versionName: String
                    let newVersionName: String
                    public func replace(comment: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiVersionCopyResponse {
                        try await self.contract.v4.templates.versions.copy.replace(
                            templateName: self.templateName,
                            versionName: self.versionName,
                            newVersionName: self.newVersionName,
                            Mailgun.API.V4.Templates.Versions.Copy.Request.ReplaceQuery(comment: comment)
                        )
                    }
                }
            }

            public struct NewTemplate: Sendable {
                let contract: Mailgun.API
                let templateName: String
                let newTemplateName: String
                public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTempleHttpapiUpdateOrDeleteTemplateOrVersionResponse {
                    try await self.contract.v4.templates.rename.replace(templateName: self.templateName, newTemplateName: self.newTemplateName)
                }
            }
        }
    }
}
