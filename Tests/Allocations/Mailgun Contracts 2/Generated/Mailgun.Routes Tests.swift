#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailgun_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MailgunContracts2.V4.Domains.Verify.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Domains.Verify.Replace.route) }
            Self.record("MailgunContracts2.V4.Domains.Webhooks.Create.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Domains.Webhooks.Create.route) }
            Self.record("MailgunContracts2.V4.Domains.Webhooks.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Domains.Webhooks.Replace.route) }
            Self.record("MailgunContracts2.V4.Domains.Webhooks.Delete.route", expected: 5) { Benchmark.consume(MailgunContracts2.V4.Domains.Webhooks.Delete.route) }
            Self.record("MailgunContracts2.V4.Domains.Keys.Activate.Replace.route", expected: 4) { Benchmark.consume(MailgunContracts2.V4.Domains.Keys.Activate.Replace.route) }
            Self.record("MailgunContracts2.V4.Domains.Keys.Deactivate.Replace.route", expected: 4) { Benchmark.consume(MailgunContracts2.V4.Domains.Keys.Deactivate.Replace.route) }
            Self.record("MailgunContracts2.V4.Domains.Keys.Get.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Domains.Keys.Get.route) }
            Self.record("MailgunContracts2.V4.Domains.List.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Domains.List.route) }
            Self.record("MailgunContracts2.V4.Domains.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Domains.Create.route) }
            Self.record("MailgunContracts2.V4.Domains.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Domains.Get.route) }
            Self.record("MailgunContracts2.V4.Domains.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Domains.Replace.route) }
            Self.record("MailgunContracts2.V4.Templates.Versions.Copy.Replace.route", expected: 4) { Benchmark.consume(MailgunContracts2.V4.Templates.Versions.Copy.Replace.route) }
            Self.record("MailgunContracts2.V4.Templates.Versions.GetTemplateNameQuery.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Templates.Versions.GetTemplateNameQuery.route) }
            Self.record("MailgunContracts2.V4.Templates.Versions.Create.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Templates.Versions.Create.route) }
            Self.record("MailgunContracts2.V4.Templates.Versions.GetTemplateNameVersionName.route", expected: 3) {
                Benchmark.consume(MailgunContracts2.V4.Templates.Versions.GetTemplateNameVersionName.route)
            }
            Self.record("MailgunContracts2.V4.Templates.Versions.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Templates.Versions.Replace.route) }
            Self.record("MailgunContracts2.V4.Templates.Versions.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Templates.Versions.Delete.route) }
            Self.record("MailgunContracts2.V4.Templates.Copy.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Templates.Copy.Replace.route) }
            Self.record("MailgunContracts2.V4.Templates.Rename.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V4.Templates.Rename.Replace.route) }
            Self.record("MailgunContracts2.V4.Templates.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Templates.GetQuery.route) }
            Self.record("MailgunContracts2.V4.Templates.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Templates.Create.route) }
            Self.record("MailgunContracts2.V4.Templates.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Templates.Delete.route) }
            Self.record("MailgunContracts2.V4.Templates.GetTemplateName.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Templates.GetTemplateName.route) }
            Self.record("MailgunContracts2.V4.Templates.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Templates.Replace.route) }
            Self.record("MailgunContracts2.V4.Templates.DeleteTemplateName.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Templates.DeleteTemplateName.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Bulk.GetListId.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Bulk.GetListId.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Bulk.Update.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Bulk.Update.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Bulk.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Bulk.Delete.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Bulk.OptionsListId.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Bulk.OptionsListId.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Bulk.GetHeaders.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Bulk.GetHeaders.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Bulk.OptionsHeaders.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Bulk.OptionsHeaders.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Preview.GetListId.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Preview.GetListId.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Preview.Update.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Preview.Update.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Preview.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Preview.Replace.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Preview.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Preview.Delete.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Preview.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Preview.Get.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Jobs.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Jobs.Get.route) }
            Self.record("MailgunContracts2.V4.Address.Validate.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V4.Address.Validate.Get.route) }
            Self.record("MailgunContracts2.V1.Dkim.Keys.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Dkim.Keys.Get.route) }
            Self.record("MailgunContracts2.V1.Dkim.Keys.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Dkim.Keys.Create.route) }
            Self.record("MailgunContracts2.V1.Dkim.Keys.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Dkim.Keys.Delete.route) }
            Self.record("MailgunContracts2.V1.Webhooks.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Webhooks.GetQuery.route) }
            Self.record("MailgunContracts2.V1.Webhooks.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Webhooks.Create.route) }
            Self.record("MailgunContracts2.V1.Webhooks.DeleteQuery.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Webhooks.DeleteQuery.route) }
            Self.record("MailgunContracts2.V1.Webhooks.GetWebhookId.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Webhooks.GetWebhookId.route) }
            Self.record("MailgunContracts2.V1.Webhooks.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Webhooks.Replace.route) }
            Self.record("MailgunContracts2.V1.Webhooks.DeleteWebhookId.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Webhooks.DeleteWebhookId.route) }
            Self.record("MailgunContracts2.V1.DkimManagement.Domains.Rotation.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V1.DkimManagement.Domains.Rotation.Replace.route) }
            Self.record("MailgunContracts2.V1.DkimManagement.Domains.Rotate.route", expected: 3) { Benchmark.consume(MailgunContracts2.V1.DkimManagement.Domains.Rotate.route) }
            Self.record("MailgunContracts2.V1.DynamicPools.Domains.Preview.Get.route", expected: 3) { Benchmark.consume(MailgunContracts2.V1.DynamicPools.Domains.Preview.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MailgunContracts2.V1.DynamicPools.Domains.History.Get.route", expected: 3) { Benchmark.consume(MailgunContracts2.V1.DynamicPools.Domains.History.Get.route) }
            Self.record("MailgunContracts2.V1.DynamicPools.Domains.Override.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V1.DynamicPools.Domains.Override.Replace.route) }
            Self.record("MailgunContracts2.V1.DynamicPools.Domains.Override.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts2.V1.DynamicPools.Domains.Override.Delete.route) }
            Self.record("MailgunContracts2.V1.DynamicPools.Domains.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.DynamicPools.Domains.Get.route) }
            Self.record("MailgunContracts2.V1.DynamicPools.History.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.DynamicPools.History.Get.route) }
            Self.record("MailgunContracts2.V1.Analytics.Metrics.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Analytics.Metrics.Create.route) }
            Self.record("MailgunContracts2.V1.Analytics.Usage.Metrics.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Analytics.Usage.Metrics.Create.route) }
            Self.record("MailgunContracts2.V1.Analytics.Logs.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Analytics.Logs.Create.route) }
            Self.record("MailgunContracts2.V1.Analytics.Tags.Limits.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Analytics.Tags.Limits.Get.route) }
            Self.record("MailgunContracts2.V1.Analytics.Tags.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Analytics.Tags.Create.route) }
            Self.record("MailgunContracts2.V1.Analytics.Tags.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Analytics.Tags.Replace.route) }
            Self.record("MailgunContracts2.V1.Analytics.Tags.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Analytics.Tags.Delete.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Alerts.Send.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Alerts.Send.Get.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Alerts.Send.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Alerts.Send.Create.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Alerts.Send.GetName.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Alerts.Send.GetName.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Alerts.Send.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Alerts.Send.Replace.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Alerts.Send.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Alerts.Send.Delete.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Limits.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Limits.Get.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Limits.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Limits.Create.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Limits.GetName.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Limits.GetName.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Limits.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Limits.Replace.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Limits.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Limits.Delete.route) }
            Self.record("MailgunContracts2.V1.Thresholds.Hits.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Thresholds.Hits.Get.route) }
            Self.record("MailgunContracts2.V1.Alerts.Events.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Events.Get.route) }
            Self.record("MailgunContracts2.V1.Alerts.Settings.Events.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Settings.Events.Create.route) }
            Self.record("MailgunContracts2.V1.Alerts.Settings.Events.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Settings.Events.Replace.route) }
            Self.record("MailgunContracts2.V1.Alerts.Settings.Events.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Settings.Events.Delete.route) }
            Self.record("MailgunContracts2.V1.Alerts.Settings.Slack.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Settings.Slack.Replace.route) }
            Self.record("MailgunContracts2.V1.Alerts.Settings.Slack.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Settings.Slack.Delete.route) }
            Self.record("MailgunContracts2.V1.Alerts.Settings.Webhooks.SigningKey.Replace.route", expected: 2) {
                Benchmark.consume(MailgunContracts2.V1.Alerts.Settings.Webhooks.SigningKey.Replace.route)
            }
            Self.record("MailgunContracts2.V1.Alerts.Settings.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Settings.Get.route) }
            Self.record("MailgunContracts2.V1.Alerts.Webhooks.Test.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Webhooks.Test.Create.route) }
            Self.record("MailgunContracts2.V1.Alerts.Email.Test.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Email.Test.Create.route) }
            Self.record("MailgunContracts2.V1.Alerts.Slack.Test.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Slack.Test.Create.route) }
            Self.record("MailgunContracts2.V1.Alerts.Slack.Oauth.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Slack.Oauth.Delete.route) }
            Self.record("MailgunContracts2.V1.Alerts.Slack.Channels.GetId.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Slack.Channels.GetId.route) }
            Self.record("MailgunContracts2.V1.Alerts.Slack.Channels.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Alerts.Slack.Channels.GetQuery.route) }
            Self.record("MailgunContracts2.V1.Keys.Public.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Keys.Public.Create.route) }
            Self.record("MailgunContracts2.V1.Keys.List.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Keys.List.route) }
            Self.record("MailgunContracts2.V1.Keys.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Keys.Create.route) }
            Self.record("MailgunContracts2.V1.Keys.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V1.Keys.Delete.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.IpPools.All.List.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.IpPools.All.List.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.IpPool.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.IpPool.Replace.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.IpPool.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.IpPool.Delete.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Get.route", expected: 3) {
                Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Get.route)
            }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Replace.route", expected: 3) {
                Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Replace.route)
            }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Delete.route", expected: 3) {
                Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Delete.route)
            }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Features.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Features.Replace.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.GetSubaccountId.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.GetSubaccountId.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.GetQuery.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Create.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Delete.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Disable.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Disable.route) }
            Self.record("MailgunContracts2.V5.Accounts.Subaccounts.Enable.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.Subaccounts.Enable.route) }
            Self.record("MailgunContracts2.V5.Accounts.HttpSigningKey.Get.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.HttpSigningKey.Get.route) }
            Self.record("MailgunContracts2.V5.Accounts.HttpSigningKey.Create.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.HttpSigningKey.Create.route) }
            Self.record("MailgunContracts2.V5.Accounts.ResendActivationEmail.Create.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Accounts.ResendActivationEmail.Create.route) }
            Self.record("MailgunContracts2.V5.Accounts.Features.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Features.Replace.route) }
            Self.record("MailgunContracts2.V5.Accounts.Limit.Custom.Monthly.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Limit.Custom.Monthly.Get.route) }
            Self.record("MailgunContracts2.V5.Accounts.Limit.Custom.Monthly.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Limit.Custom.Monthly.Replace.route) }
            Self.record("MailgunContracts2.V5.Accounts.Limit.Custom.Monthly.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Limit.Custom.Monthly.Delete.route) }
            Self.record("MailgunContracts2.V5.Accounts.Limit.Custom.Enable.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Limit.Custom.Enable.Replace.route) }
            Self.record("MailgunContracts2.V5.Accounts.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Accounts.Replace.route) }
            Self.record("MailgunContracts2.V5.Sandbox.AuthRecipients.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Sandbox.AuthRecipients.Get.route) }
            Self.record("MailgunContracts2.V5.Sandbox.AuthRecipients.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Sandbox.AuthRecipients.Create.route) }
            Self.record("MailgunContracts2.V5.Sandbox.AuthRecipients.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Sandbox.AuthRecipients.Delete.route) }
            Self.record("MailgunContracts2.V5.Users.Me.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Users.Me.Get.route) }
            Self.record("MailgunContracts2.V5.Users.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts2.V5.Users.GetQuery.route) }
            Self.record("MailgunContracts2.V5.Users.GetUserId.route", expected: 3) { Benchmark.consume(MailgunContracts2.V5.Users.GetUserId.route) }
            Self.record("MailgunContracts2.V2.X509.Status.Get.route", expected: 3) { Benchmark.consume(MailgunContracts2.V2.X509.Status.Get.route) }
            Self.record("MailgunContracts2.V2.X509.Update.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.X509.Update.route) }
            Self.record("MailgunContracts2.V2.X509.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.X509.Replace.route) }
            Self.record("MailgunContracts2.V2.Thresholds.Limits.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.Limits.Get.route) }
            Self.record("MailgunContracts2.V2.Thresholds.Limits.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.Limits.Create.route) }
            Self.record("MailgunContracts2.V2.Thresholds.Limits.GetMetric.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.Limits.GetMetric.route) }
            Self.record("MailgunContracts2.V2.Thresholds.Limits.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.Limits.Replace.route) }
            Self.record("MailgunContracts2.V2.Thresholds.Limits.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.Limits.Delete.route) }
            Self.record("MailgunContracts2.V2.Thresholds.LimitsPrimary.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.LimitsPrimary.Get.route) }
            Self.record("MailgunContracts2.V2.Thresholds.LimitsPrimary.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.LimitsPrimary.Create.route) }
            Self.record("MailgunContracts2.V2.Thresholds.LimitsPrimary.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.LimitsPrimary.Replace.route) }
            Self.record("MailgunContracts2.V2.Thresholds.LimitsPrimary.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.Thresholds.LimitsPrimary.Delete.route) }
            Self.record("MailgunContracts2.V2.IpWhitelist.Get.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.IpWhitelist.Get.route) }
            Self.record("MailgunContracts2.V2.IpWhitelist.Create.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.IpWhitelist.Create.route) }
            Self.record("MailgunContracts2.V2.IpWhitelist.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.IpWhitelist.Replace.route) }
            Self.record("MailgunContracts2.V2.IpWhitelist.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts2.V2.IpWhitelist.Delete.route) }
            Self.record("MailgunContracts2.V2.BounceClassification.Metrics.Create.route", expected: 3) { Benchmark.consume(MailgunContracts2.V2.BounceClassification.Metrics.Create.route) }
        }
    }
#endif
