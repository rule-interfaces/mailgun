extension Mailgun.Path {
    public struct V5: Sendable {
        let contract: Mailgun.API
        public var accounts: Mailgun.Path.V5.Accounts { .init(contract: contract) }
        public var sandbox: Mailgun.Path.V5.Sandbox { .init(contract: contract) }
        public var users: Mailgun.Path.V5.Users { .init(contract: contract) }
        public func user(_ userId: String) -> Mailgun.Path.V5.User { .init(contract: contract, userId: userId) }

        public struct Accounts: Sendable {
            let contract: Mailgun.API
            public var subaccounts: Mailgun.Path.V5.Accounts.Subaccounts { .init(contract: contract) }
            public var httpSigningKey: Mailgun.Path.V5.Accounts.HttpSigningKey { .init(contract: contract) }
            public var resendActivationEmail: Mailgun.Path.V5.Accounts.ResendActivationEmail { .init(contract: contract) }
            public var features: Mailgun.Path.V5.Accounts.Features { .init(contract: contract) }
            public var limit: Mailgun.Path.V5.Accounts.Limit { .init(contract: contract) }
            public func subaccountId(_ subaccountId: String) -> Mailgun.Path.V5.Accounts.SubaccountId { .init(contract: contract, subaccountId: subaccountId) }
            public func subaccount(_ subaccountId: String) -> Mailgun.Path.V5.Accounts.Subaccount { .init(contract: contract, subaccountId: subaccountId) }
            public func replace(
                name: String? = nil,
                inactiveSessionTimeout: Int64? = nil,
                absoluteSessionTimeout: Int64? = nil,
                logoutRedirectUrl: String? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage {
                try await self.contract.v5.accounts.replace(
                    Mailgun.API.V5.Accounts.Request.ReplaceQuery(
                        name: name,
                        inactiveSessionTimeout: inactiveSessionTimeout,
                        absoluteSessionTimeout: absoluteSessionTimeout,
                        logoutRedirectUrl: logoutRedirectUrl
                    )
                )
            }

            public struct Subaccounts: Sendable {
                let contract: Mailgun.API
                public var ipPools: Mailgun.Path.V5.Accounts.Subaccounts.IpPools { .init(contract: contract) }
                public func get(
                    sort: Mailgun.API.V5.Accounts.Subaccounts.Request.GetQueryQuery.Sort? = nil,
                    filter: String? = nil,
                    limit: Int64? = nil,
                    skip: Int64? = nil,
                    enabled: Bool? = nil,
                    closed: Bool? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountListResponse {
                    try await self.contract.v5.accounts.subaccounts.get(
                        Mailgun.API.V5.Accounts.Subaccounts.Request.GetQueryQuery(sort: sort, filter: filter, limit: limit, skip: skip, enabled: enabled, closed: closed)
                    )
                }
                public func create(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse {
                    try await self.contract.v5.accounts.subaccounts.create(Mailgun.API.V5.Accounts.Subaccounts.Request.CreateQuery(name: name))
                }
                public func delete(xMailgunOnBehalfOf: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage {
                    try await self.contract.v5.accounts.subaccounts.delete(Mailgun.API.V5.Accounts.Subaccounts.Request.DeleteHeaders(xMailgunOnBehalfOf: xMailgunOnBehalfOf))
                }

                public struct IpPools: Sendable {
                    let contract: Mailgun.API
                    public var all: Mailgun.Path.V5.Accounts.Subaccounts.IpPools.All { .init(contract: contract) }

                    public struct All: Sendable {
                        let contract: Mailgun.API
                        public func list() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponse {
                            try await self.contract.v5.accounts.subaccounts.ipPools.all.list()
                        }
                    }
                }
            }

            public struct HttpSigningKey: Sendable {
                let contract: Mailgun.API
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiHTTPSigningKey { try await self.contract.v5.accounts.httpSigningKey.get() }
                public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiHTTPSigningKey { try await self.contract.v5.accounts.httpSigningKey.create() }
            }

            public struct ResendActivationEmail: Sendable {
                let contract: Mailgun.API
                public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess { try await self.contract.v5.accounts.resendActivationEmail.create() }
            }

            public struct Features: Sendable {
                let contract: Mailgun.API
                public func replace(
                    webhooksRedactPii: String? = nil,
                    aiInsights: String? = nil,
                    spamContentCheckAiAnalysis: String? = nil
                ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
                    try await self.contract.v5.accounts.features.replace(
                        Mailgun.API.V5.Accounts.Features.Request.Replace(webhooksRedactPii: webhooksRedactPii, aiInsights: aiInsights, spamContentCheckAiAnalysis: spamContentCheckAiAnalysis)
                    )
                }
            }

            public struct Limit: Sendable {
                let contract: Mailgun.API
                public var custom: Mailgun.Path.V5.Accounts.Limit.Custom { .init(contract: contract) }

                public struct Custom: Sendable {
                    let contract: Mailgun.API
                    public var monthly: Mailgun.Path.V5.Accounts.Limit.Custom.Monthly { .init(contract: contract) }
                    public var enable: Mailgun.Path.V5.Accounts.Limit.Custom.Enable { .init(contract: contract) }

                    public struct Monthly: Sendable {
                        let contract: Mailgun.API
                        public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiCustomMessageLimitResponse {
                            try await self.contract.v5.accounts.limit.custom.monthly.get()
                        }
                        public func replace(limit: Double) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
                            try await self.contract.v5.accounts.limit.custom.monthly.replace(Mailgun.API.V5.Accounts.Limit.Custom.Monthly.Request.ReplaceQuery(limit: limit))
                        }
                        public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess { try await self.contract.v5.accounts.limit.custom.monthly.delete() }
                    }

                    public struct Enable: Sendable {
                        let contract: Mailgun.API
                        public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess { try await self.contract.v5.accounts.limit.custom.enable.replace() }
                    }
                }
            }

            public struct SubaccountId: Sendable {
                let contract: Mailgun.API
                let subaccountId: String
                public var ipPool: Mailgun.Path.V5.Accounts.SubaccountId.IpPool { .init(contract: contract, subaccountId: subaccountId) }

                public struct IpPool: Sendable {
                    let contract: Mailgun.API
                    let subaccountId: String
                    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse {
                        try await self.contract.v5.accounts.subaccounts.ipPool.replace(subaccountId: self.subaccountId)
                    }
                    public func delete(poolId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse {
                        try await self.contract.v5.accounts.subaccounts.ipPool.delete(subaccountId: self.subaccountId, Mailgun.API.V5.Accounts.Subaccounts.IpPool.Request.DeleteQuery(poolId: poolId))
                    }
                }
            }

            public struct Subaccount: Sendable {
                let contract: Mailgun.API
                let subaccountId: String
                public var limit: Mailgun.Path.V5.Accounts.Subaccount.Limit { .init(contract: contract, subaccountId: subaccountId) }
                public var features: Mailgun.Path.V5.Accounts.Subaccount.Features { .init(contract: contract, subaccountId: subaccountId) }
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse {
                    try await self.contract.v5.accounts.subaccounts.get(subaccountId: self.subaccountId)
                }
                public func disable(reason: String? = nil, note: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse {
                    try await self.contract.v5.accounts.subaccounts.disable(subaccountId: self.subaccountId, Mailgun.API.V5.Accounts.Subaccounts.Request.DisableQuery(reason: reason, note: note))
                }
                public func enable() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse {
                    try await self.contract.v5.accounts.subaccounts.enable(subaccountId: self.subaccountId)
                }

                public struct Limit: Sendable {
                    let contract: Mailgun.API
                    let subaccountId: String
                    public var custom: Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom { .init(contract: contract, subaccountId: subaccountId) }

                    public struct Custom: Sendable {
                        let contract: Mailgun.API
                        let subaccountId: String
                        public var monthly: Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom.Monthly { .init(contract: contract, subaccountId: subaccountId) }

                        public struct Monthly: Sendable {
                            let contract: Mailgun.API
                            let subaccountId: String
                            public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiCustomMessageLimitResponse {
                                try await self.contract.v5.accounts.subaccounts.limit.custom.monthly.get(subaccountId: self.subaccountId)
                            }
                            public func replace(limit: Double) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
                                try await self.contract.v5.accounts.subaccounts.limit.custom.monthly.replace(
                                    subaccountId: self.subaccountId,
                                    Mailgun.API.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Request.ReplaceQuery(limit: limit)
                                )
                            }
                            public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
                                try await self.contract.v5.accounts.subaccounts.limit.custom.monthly.delete(subaccountId: self.subaccountId)
                            }
                        }
                    }
                }

                public struct Features: Sendable {
                    let contract: Mailgun.API
                    let subaccountId: String
                    public func replace(
                        emailPreview: String? = nil,
                        inboxPlacement: String? = nil,
                        sending: String? = nil,
                        validations: String? = nil,
                        validationsBulk: String? = nil
                    ) async throws(Mailgun.Failure) -> Mailgun.API.V5.Accounts.Subaccounts.Features.Reply.Replace {
                        try await self.contract.v5.accounts.subaccounts.features.replace(
                            subaccountId: self.subaccountId,
                            Mailgun.API.V5.Accounts.Subaccounts.Features.Request.Replace(
                                emailPreview: emailPreview,
                                inboxPlacement: inboxPlacement,
                                sending: sending,
                                validations: validations,
                                validationsBulk: validationsBulk
                            )
                        )
                    }
                }
            }
        }

        public struct Sandbox: Sendable {
            let contract: Mailgun.API
            public var authRecipients: Mailgun.Path.V5.Sandbox.AuthRecipients { .init(contract: contract) }
            public func email(_ email: String) -> Mailgun.Path.V5.Sandbox.Email { .init(contract: contract, email: email) }

            public struct AuthRecipients: Sendable {
                let contract: Mailgun.API
                public func get() async throws(Mailgun.Failure) -> Mailgun.API.V5.Sandbox.AuthRecipients.Reply.Get { try await self.contract.v5.sandbox.authRecipients.get() }
                public func create(email: String) async throws(Mailgun.Failure) -> Mailgun.API.V5.Sandbox.AuthRecipients.Reply.Create {
                    try await self.contract.v5.sandbox.authRecipients.create(Mailgun.API.V5.Sandbox.AuthRecipients.Request.CreateQuery(email: email))
                }
            }

            public struct Email: Sendable {
                let contract: Mailgun.API
                let email: String
                public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage { try await self.contract.v5.sandbox.authRecipients.delete(email: self.email) }
            }
        }

        public struct Users: Sendable {
            let contract: Mailgun.API
            public var me: Mailgun.Path.V5.Users.Me { .init(contract: contract) }
            public func get(
                role: Mailgun.API.V5.Users.Request.GetQueryQuery.Role? = nil,
                limit: Int64? = nil,
                skip: Int64? = nil
            ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserListResponse {
                try await self.contract.v5.users.get(Mailgun.API.V5.Users.Request.GetQueryQuery(role: role, limit: limit, skip: skip))
            }

            public struct Me: Sendable {
                let contract: Mailgun.API
                public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserResponse { try await self.contract.v5.users.me.get() }
            }
        }

        public struct User: Sendable {
            let contract: Mailgun.API
            let userId: String
            public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserResponse { try await self.contract.v5.users.get(userId: self.userId) }
        }
    }
}
