#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailgun_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MailgunContracts1.V3.Domains.Messages.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Messages.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.Messages.Update.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Messages.Update.route) }
            Self.record("MailgunContracts1.V3.Domains.Webhooks.GetDomain.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Webhooks.GetDomain.route) }
            Self.record("MailgunContracts1.V3.Domains.Webhooks.Create.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Webhooks.Create.route) }
            Self.record("MailgunContracts1.V3.Domains.Webhooks.GetDomainName.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Webhooks.GetDomainName.route) }
            Self.record("MailgunContracts1.V3.Domains.Webhooks.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Webhooks.Replace.route) }
            Self.record("MailgunContracts1.V3.Domains.Webhooks.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Webhooks.Delete.route) }
            Self.record("MailgunContracts1.V3.Domains.Tracking.Click.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Tracking.Click.Replace.route) }
            Self.record("MailgunContracts1.V3.Domains.Tracking.Open.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Tracking.Open.Replace.route) }
            Self.record("MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Tracking.Unsubscribe.Replace.route) }
            Self.record("MailgunContracts1.V3.Domains.Tracking.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Tracking.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.DkimAuthority.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.DkimAuthority.Replace.route) }
            Self.record("MailgunContracts1.V3.Domains.DkimSelector.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.DkimSelector.Replace.route) }
            Self.record("MailgunContracts1.V3.Domains.SendingQueues.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.SendingQueues.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.Ips.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Ips.Delete.route) }
            Self.record("MailgunContracts1.V3.Domains.Pool.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Pool.Delete.route) }
            Self.record("MailgunContracts1.V3.Domains.DynamicPools.Assignable.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Domains.DynamicPools.Assignable.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.DynamicPools.Create.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.DynamicPools.Create.route) }
            Self.record("MailgunContracts1.V3.Domains.DynamicPools.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.DynamicPools.Delete.route) }
            Self.record("MailgunContracts1.V3.Domains.All.DynamicPools.Enroll.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Domains.All.DynamicPools.Enroll.Create.route) }
            Self.record("MailgunContracts1.V3.Domains.Tag.Devices.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Tag.Devices.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.Tag.Providers.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Tag.Providers.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.Tag.Countries.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Tag.Countries.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.Limits.Tag.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Limits.Tag.Get.route) }
            Self.record("MailgunContracts1.V3.Domains.Credentials.List.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Credentials.List.route) }
            Self.record("MailgunContracts1.V3.Domains.Credentials.Create.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Credentials.Create.route) }
            Self.record("MailgunContracts1.V3.Domains.Credentials.DeleteDomainName.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Credentials.DeleteDomainName.route) }
            Self.record("MailgunContracts1.V3.Domains.Credentials.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Credentials.Replace.route) }
            Self.record("MailgunContracts1.V3.Domains.Credentials.DeleteDomainNameSpec.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Domains.Credentials.DeleteDomainNameSpec.route) }
            Self.record("MailgunContracts1.V3.Domains.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Domains.Delete.route) }
            Self.record("MailgunContracts1.V3.Ips.Domain.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Domain.Get.route) }
            Self.record("MailgunContracts1.V3.Ips.Domain.Update.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Domain.Update.route) }
            Self.record("MailgunContracts1.V3.Ips.Account.Settings.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Account.Settings.Get.route) }
            Self.record("MailgunContracts1.V3.Ips.Account.Settings.Update.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Account.Settings.Update.route) }
            Self.record("MailgunContracts1.V3.Ips.Domains.List.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Ips.Domains.List.route) }
            Self.record("MailgunContracts1.V3.Ips.Domains.Create.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Ips.Domains.Create.route) }
            Self.record("MailgunContracts1.V3.Ips.Domains.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Ips.Domains.Delete.route) }
            Self.record("MailgunContracts1.V3.Ips.Request.New.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Request.New.Get.route) }
            Self.record("MailgunContracts1.V3.Ips.Request.New.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Request.New.Create.route) }
            Self.record("MailgunContracts1.V3.Ips.Details.All.List.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Details.All.List.route) }
            Self.record("MailgunContracts1.V3.Ips.Subaccounts.Update.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Subaccounts.Update.route) }
            Self.record("MailgunContracts1.V3.Ips.List.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.List.route) }
            Self.record("MailgunContracts1.V3.Ips.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Ips.Get.route) }
            Self.record("MailgunContracts1.V3.Ips.IpBand.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Ips.IpBand.route) }
            Self.record("MailgunContracts1.V3.DynamicPools.All.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.DynamicPools.All.Create.route) }
            Self.record("MailgunContracts1.V3.DynamicPools.All.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.DynamicPools.All.Delete.route) }
            Self.record("MailgunContracts1.V3.DynamicPools.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.DynamicPools.Get.route) }
            Self.record("MailgunContracts1.V3.DynamicPools.UpdatePoolNameIp.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.DynamicPools.UpdatePoolNameIp.route) }
            Self.record("MailgunContracts1.V3.DynamicPools.UpdatePoolNameRequest.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.DynamicPools.UpdatePoolNameRequest.route) }
            Self.record("MailgunContracts1.V3.IpPools.Domains.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.IpPools.Domains.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MailgunContracts1.V3.IpPools.Ips.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.IpPools.Ips.Replace.route) }
            Self.record("MailgunContracts1.V3.IpPools.Ips.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.IpPools.Ips.Delete.route) }
            Self.record("MailgunContracts1.V3.IpPools.Delegate.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.IpPools.Delegate.Replace.route) }
            Self.record("MailgunContracts1.V3.IpPools.Delegate.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.IpPools.Delegate.Delete.route) }
            Self.record("MailgunContracts1.V3.IpPools.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpPools.Get.route) }
            Self.record("MailgunContracts1.V3.IpPools.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpPools.Create.route) }
            Self.record("MailgunContracts1.V3.IpPools.GetPoolId.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpPools.GetPoolId.route) }
            Self.record("MailgunContracts1.V3.IpPools.Update.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpPools.Update.route) }
            Self.record("MailgunContracts1.V3.IpPools.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpPools.Delete.route) }
            Self.record("MailgunContracts1.V3.IpPools.IpsJson.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.IpPools.IpsJson.route) }
            Self.record("MailgunContracts1.V3.IpWarmups.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpWarmups.GetQuery.route) }
            Self.record("MailgunContracts1.V3.IpWarmups.GetAddr.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpWarmups.GetAddr.route) }
            Self.record("MailgunContracts1.V3.IpWarmups.Update.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpWarmups.Update.route) }
            Self.record("MailgunContracts1.V3.IpWarmups.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.IpWarmups.Delete.route) }
            Self.record("MailgunContracts1.V3.Envelopes.Delete.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Envelopes.Delete.route) }
            Self.record("MailgunContracts1.V3.Events.Get.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Events.Get.route) }
            Self.record("MailgunContracts1.V3.Tags.Get.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Tags.Get.route) }
            Self.record("MailgunContracts1.V3.Tag.Stats.Aggregates.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Tag.Stats.Aggregates.Get.route) }
            Self.record("MailgunContracts1.V3.Tag.Stats.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Tag.Stats.Get.route) }
            Self.record("MailgunContracts1.V3.Tag.Get.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Tag.Get.route) }
            Self.record("MailgunContracts1.V3.Tag.Replace.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Tag.Replace.route) }
            Self.record("MailgunContracts1.V3.Tag.Delete.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Tag.Delete.route) }
            Self.record("MailgunContracts1.V3.Stats.Total.Domains.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Stats.Total.Domains.Get.route) }
            Self.record("MailgunContracts1.V3.Stats.Total.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Stats.Total.GetQuery.route) }
            Self.record("MailgunContracts1.V3.Stats.Total.GetDomain.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Stats.Total.GetDomain.route) }
            Self.record("MailgunContracts1.V3.Stats.Filter.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Stats.Filter.Get.route) }
            Self.record("MailgunContracts1.V3.Aggregates.Providers.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Aggregates.Providers.Get.route) }
            Self.record("MailgunContracts1.V3.Aggregates.Devices.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Aggregates.Devices.Get.route) }
            Self.record("MailgunContracts1.V3.Aggregates.Countries.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Aggregates.Countries.Get.route) }
            Self.record("MailgunContracts1.V3.Unsubscribes.Import.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Unsubscribes.Import.Create.route) }
            Self.record("MailgunContracts1.V3.Unsubscribes.Get.route", expected: 12) { Benchmark.consume(MailgunContracts1.V3.Unsubscribes.Get.route) }
            Self.record("MailgunContracts1.V3.Unsubscribes.Delete.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Unsubscribes.Delete.route) }
            Self.record("MailgunContracts1.V3.Unsubscribes.List.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Unsubscribes.List.route) }
            Self.record("MailgunContracts1.V3.Unsubscribes.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Unsubscribes.Create.route) }
            Self.record("MailgunContracts1.V3.Unsubscribes.Clear.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Unsubscribes.Clear.route) }
            Self.record("MailgunContracts1.V3.Bounces.Import.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Bounces.Import.Create.route) }
            Self.record("MailgunContracts1.V3.Bounces.Get.route", expected: 12) { Benchmark.consume(MailgunContracts1.V3.Bounces.Get.route) }
            Self.record("MailgunContracts1.V3.Bounces.Delete.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Bounces.Delete.route) }
            Self.record("MailgunContracts1.V3.Bounces.List.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Bounces.List.route) }
            Self.record("MailgunContracts1.V3.Bounces.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Bounces.Create.route) }
            Self.record("MailgunContracts1.V3.Bounces.Clear.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Bounces.Clear.route) }
            Self.record("MailgunContracts1.V3.Complaints.Import.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Complaints.Import.Create.route) }
            Self.record("MailgunContracts1.V3.Complaints.Get.route", expected: 12) { Benchmark.consume(MailgunContracts1.V3.Complaints.Get.route) }
            Self.record("MailgunContracts1.V3.Complaints.Delete.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Complaints.Delete.route) }
            Self.record("MailgunContracts1.V3.Complaints.List.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Complaints.List.route) }
            Self.record("MailgunContracts1.V3.Complaints.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Complaints.Create.route) }
            Self.record("MailgunContracts1.V3.Complaints.Clear.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Complaints.Clear.route) }
            Self.record("MailgunContracts1.V3.Whitelists.Import.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Whitelists.Import.Create.route) }
            Self.record("MailgunContracts1.V3.Whitelists.GetDomainNameValue.route", expected: 12) { Benchmark.consume(MailgunContracts1.V3.Whitelists.GetDomainNameValue.route) }
            Self.record("MailgunContracts1.V3.Whitelists.DeleteDomainNameValue.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Whitelists.DeleteDomainNameValue.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("MailgunContracts1.V3.Whitelists.GetDomainNameQuery.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Whitelists.GetDomainNameQuery.route) }
            Self.record("MailgunContracts1.V3.Whitelists.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Whitelists.Create.route) }
            Self.record("MailgunContracts1.V3.Whitelists.DeleteDomainName.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Whitelists.DeleteDomainName.route) }
            Self.record("MailgunContracts1.V3.Routes.Match.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Routes.Match.Get.route) }
            Self.record("MailgunContracts1.V3.Routes.List.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Routes.List.route) }
            Self.record("MailgunContracts1.V3.Routes.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Routes.Create.route) }
            Self.record("MailgunContracts1.V3.Routes.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Routes.Get.route) }
            Self.record("MailgunContracts1.V3.Routes.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Routes.Replace.route) }
            Self.record("MailgunContracts1.V3.Routes.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Routes.Delete.route) }
            Self.record("MailgunContracts1.V3.Lists.Members.Pages.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Members.Pages.Get.route) }
            Self.record("MailgunContracts1.V3.Lists.Members.List.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Members.List.route) }
            Self.record("MailgunContracts1.V3.Lists.Members.Create.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Members.Create.route) }
            Self.record("MailgunContracts1.V3.Lists.Members.Get.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Lists.Members.Get.route) }
            Self.record("MailgunContracts1.V3.Lists.Members.Replace.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Members.Replace.route) }
            Self.record("MailgunContracts1.V3.Lists.Members.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Members.Delete.route) }
            Self.record("MailgunContracts1.V3.Lists.Pages.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Lists.Pages.Get.route) }
            Self.record("MailgunContracts1.V3.Lists.Validate.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Validate.Get.route) }
            Self.record("MailgunContracts1.V3.Lists.Validate.Create.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Validate.Create.route) }
            Self.record("MailgunContracts1.V3.Lists.Validate.Delete.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Validate.Delete.route) }
            Self.record("MailgunContracts1.V3.Lists.List.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Lists.List.route) }
            Self.record("MailgunContracts1.V3.Lists.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Lists.Create.route) }
            Self.record("MailgunContracts1.V3.Lists.MembersJson.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.MembersJson.route) }
            Self.record("MailgunContracts1.V3.Lists.MembersCsv.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.MembersCsv.route) }
            Self.record("MailgunContracts1.V3.Lists.Get.route", expected: 3) { Benchmark.consume(MailgunContracts1.V3.Lists.Get.route) }
            Self.record("MailgunContracts1.V3.Lists.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Lists.Replace.route) }
            Self.record("MailgunContracts1.V3.Lists.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Lists.Delete.route) }
            Self.record("MailgunContracts1.V3.Templates.Versions.Copy.Replace.route", expected: 5) { Benchmark.consume(MailgunContracts1.V3.Templates.Versions.Copy.Replace.route) }
            Self.record("MailgunContracts1.V3.Templates.Versions.GetDomainNameTemplateNameQuery.route", expected: 5) {
                Benchmark.consume(MailgunContracts1.V3.Templates.Versions.GetDomainNameTemplateNameQuery.route)
            }
            Self.record("MailgunContracts1.V3.Templates.Versions.Create.route", expected: 5) { Benchmark.consume(MailgunContracts1.V3.Templates.Versions.Create.route) }
            Self.record("MailgunContracts1.V3.Templates.Versions.GetDomainNameTemplateNameVersionName.route", expected: 4) {
                Benchmark.consume(MailgunContracts1.V3.Templates.Versions.GetDomainNameTemplateNameVersionName.route)
            }
            Self.record("MailgunContracts1.V3.Templates.Versions.Replace.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.Versions.Replace.route) }
            Self.record("MailgunContracts1.V3.Templates.Versions.Delete.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.Versions.Delete.route) }
            Self.record("MailgunContracts1.V3.Templates.Copy.Replace.route", expected: 5) { Benchmark.consume(MailgunContracts1.V3.Templates.Copy.Replace.route) }
            Self.record("MailgunContracts1.V3.Templates.Rename.Replace.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.Rename.Replace.route) }
            Self.record("MailgunContracts1.V3.Templates.GetDomainNameQuery.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.GetDomainNameQuery.route) }
            Self.record("MailgunContracts1.V3.Templates.Create.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.Create.route) }
            Self.record("MailgunContracts1.V3.Templates.DeleteDomainName.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.DeleteDomainName.route) }
            Self.record("MailgunContracts1.V3.Templates.GetDomainNameTemplateName.route", expected: 12) { Benchmark.consume(MailgunContracts1.V3.Templates.GetDomainNameTemplateName.route) }
            Self.record("MailgunContracts1.V3.Templates.Replace.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.Replace.route) }
            Self.record("MailgunContracts1.V3.Templates.DeleteDomainNameTemplateName.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Templates.DeleteDomainNameTemplateName.route) }
            Self.record("MailgunContracts1.V3.Forwards.GetId.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Forwards.GetId.route) }
            Self.record("MailgunContracts1.V3.Forwards.Replace.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Forwards.Replace.route) }
            Self.record("MailgunContracts1.V3.Forwards.Delete.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Forwards.Delete.route) }
            Self.record("MailgunContracts1.V3.Forwards.GetQuery.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Forwards.GetQuery.route) }
            Self.record("MailgunContracts1.V3.Forwards.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Forwards.Create.route) }
            Self.record("MailgunContracts1.V3.Address.Validate.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Validate.Get.route) }
            Self.record("MailgunContracts1.V3.Address.Validate.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Validate.Create.route) }
            Self.record("MailgunContracts1.V3.Address.Private.Validate.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Private.Validate.Get.route) }
            Self.record("MailgunContracts1.V3.Address.Private.Validate.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Private.Validate.Create.route) }
            Self.record("MailgunContracts1.V3.Address.Private.Parse.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Private.Parse.Get.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("MailgunContracts1.V3.Address.Private.Parse.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Private.Parse.Create.route) }
            Self.record("MailgunContracts1.V3.Address.Parse.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Parse.Get.route) }
            Self.record("MailgunContracts1.V3.Address.Parse.Create.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Parse.Create.route) }
            Self.record("MailgunContracts1.V3.Address.Public.Threshold.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Public.Threshold.Get.route) }
            Self.record("MailgunContracts1.V3.Address.Platform.Threshold.Get.route", expected: 2) { Benchmark.consume(MailgunContracts1.V3.Address.Platform.Threshold.Get.route) }
            Self.record("MailgunContracts1.V3.Messages.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.Messages.route) }
            Self.record("MailgunContracts1.V3.MessagesMime.route", expected: 4) { Benchmark.consume(MailgunContracts1.V3.MessagesMime.route) }
        }
    }
#endif
