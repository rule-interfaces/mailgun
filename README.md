# mailgun

Mailgun's API on the rule.codes stack

Class: composition.

## Install

- `.package(url: "https://github.com/rule-interfaces/mailgun", branch: "main")`
- `.product(name: "Mailgun", package: "mailgun")`
- `.product(name: "Mailgun Arguments", package: "mailgun")`
- `.product(name: "Mailgun HTTP Client", package: "mailgun")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Mailgun Sender", package: "mailgun")`
- `.product(name: "Mailgun Test Support", package: "mailgun")`

## Products

- `Mailgun` (library)
- `Mailgun Arguments` (library)
- `Mailgun HTTP Client` (library)
- `Mailgun Sender` (library)
- `Mailgun Test Support` (library)

## Traits

- `HTTPClient`
- `Mail`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Mailgun

- `Mailgun.API` (typealias)
- `Mailgun.Forwarded` (struct)
- `Mailgun.Forwarded.Fields` (struct)
- `Mailgun.Forwarded.Fields.Buffer` (typealias)
- `Mailgun.Forwarded.Fields.Failure` (typealias)
- `Mailgun.Forwarded.Fields.Input` (typealias)
- `Mailgun.Forwarded.Fields.Output` (typealias)
- `Mailgun.Forwarded.Stripped` (struct)
- `Mailgun.Forwarding` (struct)
- `Mailgun.Forwarding.Interface` (protocol)
- `Mailgun.Key` (struct)
- `Mailgun.Path` (struct)
- `Mailgun.Path.V1` (struct)
- `Mailgun.Path.V1.Alerts` (struct)
- `Mailgun.Path.V1.Alerts.Email` (struct)
- `Mailgun.Path.V1.Alerts.Email.Test` (struct)
- `Mailgun.Path.V1.Alerts.Events` (struct)
- `Mailgun.Path.V1.Alerts.Settings` (struct)
- `Mailgun.Path.V1.Alerts.Settings.Events` (struct)
- `Mailgun.Path.V1.Alerts.Settings.Events.Item` (struct)
- `Mailgun.Path.V1.Alerts.Settings.Slack` (struct)
- `Mailgun.Path.V1.Alerts.Settings.Webhooks` (struct)
- `Mailgun.Path.V1.Alerts.Settings.Webhooks.SigningKey` (struct)
- `Mailgun.Path.V1.Alerts.Slack` (struct)
- `Mailgun.Path.V1.Alerts.Slack.Channels` (struct)
- `Mailgun.Path.V1.Alerts.Slack.Channels.Item` (struct)
- `Mailgun.Path.V1.Alerts.Slack.Oauth` (struct)
- `Mailgun.Path.V1.Alerts.Slack.Test` (struct)
- `Mailgun.Path.V1.Alerts.Webhooks` (struct)
- `Mailgun.Path.V1.Alerts.Webhooks.Test` (struct)
- `Mailgun.Path.V1.Analytics` (struct)
- `Mailgun.Path.V1.Analytics.Logs` (struct)
- `Mailgun.Path.V1.Analytics.Metrics` (struct)
- `Mailgun.Path.V1.Analytics.Tags` (struct)
- `Mailgun.Path.V1.Analytics.Tags.Limits` (struct)
- `Mailgun.Path.V1.Analytics.Usage` (struct)
- `Mailgun.Path.V1.Analytics.Usage.Metrics` (struct)
- `Mailgun.Path.V1.Dkim` (struct)
- `Mailgun.Path.V1.Dkim.Keys` (struct)
- `Mailgun.Path.V1.DkimManagement` (struct)
- `Mailgun.Path.V1.DkimManagement.Domains` (struct)
- `Mailgun.Path.V1.DkimManagement.Domains.Item` (struct)
- `Mailgun.Path.V1.DkimManagement.Domains.Item.Rotation` (struct)
- `Mailgun.Path.V1.DynamicPools` (struct)
- `Mailgun.Path.V1.DynamicPools.Domains` (struct)
- `Mailgun.Path.V1.DynamicPools.Domains.Item` (struct)
- `Mailgun.Path.V1.DynamicPools.Domains.Item.History` (struct)
- `Mailgun.Path.V1.DynamicPools.Domains.Item.Override` (struct)
- `Mailgun.Path.V1.DynamicPools.Domains.Item.Preview` (struct)
- `Mailgun.Path.V1.DynamicPools.History` (struct)
- `Mailgun.Path.V1.Key` (struct)
- `Mailgun.Path.V1.Keys` (struct)
- `Mailgun.Path.V1.Keys.Public` (struct)
- `Mailgun.Path.V1.Thresholds` (struct)
- `Mailgun.Path.V1.Thresholds.Alerts` (struct)
- `Mailgun.Path.V1.Thresholds.Alerts.Send` (struct)
- `Mailgun.Path.V1.Thresholds.Alerts.Send.Item` (struct)
- `Mailgun.Path.V1.Thresholds.Hits` (struct)
- `Mailgun.Path.V1.Thresholds.Limits` (struct)
- `Mailgun.Path.V1.Thresholds.Limits.Item` (struct)
- `Mailgun.Path.V1.Webhook` (struct)
- `Mailgun.Path.V1.Webhooks` (struct)
- `Mailgun.Path.V2` (struct)
- `Mailgun.Path.V2.BounceClassification` (struct)
- `Mailgun.Path.V2.BounceClassification.Metrics` (struct)
- `Mailgun.Path.V2.Domain` (struct)
- `Mailgun.Path.V2.Domain.Status` (struct)
- `Mailgun.Path.V2.IpWhitelist` (struct)
- `Mailgun.Path.V2.Thresholds` (struct)
- `Mailgun.Path.V2.Thresholds.Limits` (struct)
- `Mailgun.Path.V2.Thresholds.LimitsPrimary` (struct)
- `Mailgun.Path.V2.Thresholds.Metric` (struct)
- `Mailgun.Path.V2.X509` (struct)
- `Mailgun.Path.V3` (struct)
- `Mailgun.Path.V3.Address` (struct)
- `Mailgun.Path.V3.Address.Parse` (struct)
- `Mailgun.Path.V3.Address.Platform` (struct)
- `Mailgun.Path.V3.Address.Platform.Threshold` (struct)
- `Mailgun.Path.V3.Address.Private` (struct)
- `Mailgun.Path.V3.Address.Private.Parse` (struct)
- `Mailgun.Path.V3.Address.Private.Validate` (struct)
- `Mailgun.Path.V3.Address.Public` (struct)
- `Mailgun.Path.V3.Address.Public.Threshold` (struct)
- `Mailgun.Path.V3.Address.Validate` (struct)
- `Mailgun.Path.V3.Domains` (struct)
- `Mailgun.Path.V3.Domains.All` (struct)
- `Mailgun.Path.V3.Domains.All.DynamicPools` (struct)
- `Mailgun.Path.V3.Domains.All.DynamicPools.Enroll` (struct)
- `Mailgun.Path.V3.Domains.DynamicPools` (struct)
- `Mailgun.Path.V3.Domains.DynamicPools.Assignable` (struct)
- `Mailgun.Path.V3.Domains.Item` (struct)
- `Mailgun.Path.V3.Domains.Item.Credentials` (struct)
- `Mailgun.Path.V3.Domains.Item.Messages` (struct)
- `Mailgun.Path.V3.Domains.Item.Spec` (struct)
- `Mailgun.Path.V3.Domains.Item.StorageKey` (struct)
- `Mailgun.Path.V3.Domains.Item.Webhook` (struct)
- `Mailgun.Path.V3.Domains.Item.Webhooks` (struct)
- `Mailgun.Path.V3.Domains.ItemStep` (struct)
- `Mailgun.Path.V3.Domains.ItemStep.Limits` (struct)
- `Mailgun.Path.V3.Domains.ItemStep.Limits.Tag` (struct)
- `Mailgun.Path.V3.Domains.ItemStep.Tag` (struct)
- `Mailgun.Path.V3.Domains.ItemStep.Tag.Countries` (struct)
- `Mailgun.Path.V3.Domains.ItemStep.Tag.Devices` (struct)
- `Mailgun.Path.V3.Domains.ItemStep.Tag.Providers` (struct)
- `Mailgun.Path.V3.Domains.ItemStep.Webhooks` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.DkimAuthority` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.DkimSelector` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.DynamicPools` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Ips` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Ips.Item` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Pool` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Pool.Item` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.SendingQueues` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Tracking` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Tracking.Click` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Tracking.Open` (struct)
- `Mailgun.Path.V3.Domains.ItemStep2.Tracking.Unsubscribe` (struct)
- `Mailgun.Path.V3.DynamicPools` (struct)
- `Mailgun.Path.V3.DynamicPools.All` (struct)
- `Mailgun.Path.V3.DynamicPools.Item` (struct)
- `Mailgun.Path.V3.DynamicPools.ItemStep` (struct)
- `Mailgun.Path.V3.Forwards` (struct)
- `Mailgun.Path.V3.Forwards.Item` (struct)
- `Mailgun.Path.V3.IpPools` (struct)
- `Mailgun.Path.V3.IpPools.Item` (struct)
- `Mailgun.Path.V3.IpPools.Item.Delegate` (struct)
- `Mailgun.Path.V3.IpPools.Item.Domains` (struct)
- `Mailgun.Path.V3.IpPools.Item.Ip` (struct)
- `Mailgun.Path.V3.IpPools.Item.Ips` (struct)
- `Mailgun.Path.V3.IpWarmups` (struct)
- `Mailgun.Path.V3.IpWarmups.Item` (struct)
- `Mailgun.Path.V3.Ips` (struct)
- `Mailgun.Path.V3.Ips.Account` (struct)
- `Mailgun.Path.V3.Ips.Account.Settings` (struct)
- `Mailgun.Path.V3.Ips.Details` (struct)
- `Mailgun.Path.V3.Ips.Details.All` (struct)
- `Mailgun.Path.V3.Ips.Domain` (struct)
- `Mailgun.Path.V3.Ips.Domain.Item` (struct)
- `Mailgun.Path.V3.Ips.Item` (struct)
- `Mailgun.Path.V3.Ips.Item.Domains` (struct)
- `Mailgun.Path.V3.Ips.ItemStep` (struct)
- `Mailgun.Path.V3.Ips.Request` (struct)
- `Mailgun.Path.V3.Ips.Request.New` (struct)
- `Mailgun.Path.V3.Ips.Subaccounts` (struct)
- `Mailgun.Path.V3.Item` (struct)
- `Mailgun.Path.V3.Item.Bounces` (struct)
- `Mailgun.Path.V3.Item.Bounces.Import` (struct)
- `Mailgun.Path.V3.Item.Bounces.Item` (struct)
- `Mailgun.Path.V3.Item.Complaints` (struct)
- `Mailgun.Path.V3.Item.Complaints.Import` (struct)
- `Mailgun.Path.V3.Item.Complaints.Item` (struct)
- `Mailgun.Path.V3.Item.Envelopes` (struct)
- `Mailgun.Path.V3.Item.Events` (struct)
- `Mailgun.Path.V3.Item.Template` (struct)
- `Mailgun.Path.V3.Item.Template.Copy` (struct)
- `Mailgun.Path.V3.Item.Template.NewTemplate` (struct)
- `Mailgun.Path.V3.Item.Template.Rename` (struct)
- `Mailgun.Path.V3.Item.Template.Version` (struct)
- `Mailgun.Path.V3.Item.Template.Version.Copy` (struct)
- `Mailgun.Path.V3.Item.Template.Version.NewVersion` (struct)
- `Mailgun.Path.V3.Item.Template.Versions` (struct)
- `Mailgun.Path.V3.Item.Templates` (struct)
- `Mailgun.Path.V3.Item.Unsubscribes` (struct)
- `Mailgun.Path.V3.Item.Unsubscribes.Import` (struct)
- `Mailgun.Path.V3.Item.Unsubscribes.Item` (struct)
- `Mailgun.Path.V3.Item.Value` (struct)
- `Mailgun.Path.V3.Item.Whitelists` (struct)
- `Mailgun.Path.V3.Item.Whitelists.Import` (struct)
- `Mailgun.Path.V3.ItemStep` (struct)
- `Mailgun.Path.V3.ItemStep.Aggregates` (struct)
- `Mailgun.Path.V3.ItemStep.Aggregates.Countries` (struct)
- `Mailgun.Path.V3.ItemStep.Aggregates.Devices` (struct)
- `Mailgun.Path.V3.ItemStep.Aggregates.Providers` (struct)
- `Mailgun.Path.V3.ItemStep.Stats` (struct)
- `Mailgun.Path.V3.ItemStep.Stats.Total` (struct)
- `Mailgun.Path.V3.ItemStep.Tag` (struct)
- `Mailgun.Path.V3.ItemStep.Tag.Stats` (struct)
- `Mailgun.Path.V3.ItemStep.Tag.Stats.Aggregates` (struct)
- `Mailgun.Path.V3.ItemStep.Tags` (struct)
- `Mailgun.Path.V3.List` (struct)
- `Mailgun.Path.V3.List.Validate` (struct)
- `Mailgun.Path.V3.ListAddress` (struct)
- `Mailgun.Path.V3.ListAddress.MemberAddress` (struct)
- `Mailgun.Path.V3.ListAddress.Members` (struct)
- `Mailgun.Path.V3.ListAddress.Members.Pages` (struct)
- `Mailgun.Path.V3.Lists` (struct)
- `Mailgun.Path.V3.Lists.Pages` (struct)
- `Mailgun.Path.V3.Routes` (struct)
- `Mailgun.Path.V3.Routes.Item` (struct)
- `Mailgun.Path.V3.Routes.Match` (struct)
- `Mailgun.Path.V3.Stats` (struct)
- `Mailgun.Path.V3.Stats.Filter` (struct)
- `Mailgun.Path.V3.Stats.Total` (struct)
- `Mailgun.Path.V3.Stats.Total.Domains` (struct)
- `Mailgun.Path.V4` (struct)
- `Mailgun.Path.V4.Address` (struct)
- `Mailgun.Path.V4.Address.Validate` (struct)
- `Mailgun.Path.V4.Address.Validate.Bulk` (struct)
- `Mailgun.Path.V4.Address.Validate.Bulk.Item` (struct)
- `Mailgun.Path.V4.Address.Validate.Jobs` (struct)
- `Mailgun.Path.V4.Address.Validate.Preview` (struct)
- `Mailgun.Path.V4.Address.Validate.Preview.Item` (struct)
- `Mailgun.Path.V4.Authority` (struct)
- `Mailgun.Path.V4.Authority.Keys` (struct)
- `Mailgun.Path.V4.Authority.Selector` (struct)
- `Mailgun.Path.V4.Authority.Selector.Activate` (struct)
- `Mailgun.Path.V4.Authority.Selector.Deactivate` (struct)
- `Mailgun.Path.V4.Domain` (struct)
- `Mailgun.Path.V4.Domain.Webhooks` (struct)
- `Mailgun.Path.V4.Domains` (struct)
- `Mailgun.Path.V4.Domains.Item` (struct)
- `Mailgun.Path.V4.Domains.Item.Verify` (struct)
- `Mailgun.Path.V4.Template` (struct)
- `Mailgun.Path.V4.Template.Copy` (struct)
- `Mailgun.Path.V4.Template.NewTemplate` (struct)
- `Mailgun.Path.V4.Template.Rename` (struct)
- `Mailgun.Path.V4.Template.Version` (struct)
- `Mailgun.Path.V4.Template.Version.Copy` (struct)
- `Mailgun.Path.V4.Template.Version.NewVersion` (struct)
- `Mailgun.Path.V4.Template.Versions` (struct)
- `Mailgun.Path.V4.Templates` (struct)
- `Mailgun.Path.V5` (struct)
- `Mailgun.Path.V5.Accounts` (struct)
- `Mailgun.Path.V5.Accounts.Features` (struct)
- `Mailgun.Path.V5.Accounts.HttpSigningKey` (struct)
- `Mailgun.Path.V5.Accounts.Limit` (struct)
- `Mailgun.Path.V5.Accounts.Limit.Custom` (struct)
- `Mailgun.Path.V5.Accounts.Limit.Custom.Enable` (struct)
- `Mailgun.Path.V5.Accounts.Limit.Custom.Monthly` (struct)
- `Mailgun.Path.V5.Accounts.ResendActivationEmail` (struct)
- `Mailgun.Path.V5.Accounts.Subaccount` (struct)
- `Mailgun.Path.V5.Accounts.Subaccount.Features` (struct)
- `Mailgun.Path.V5.Accounts.Subaccount.Limit` (struct)
- `Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom` (struct)
- `Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom.Monthly` (struct)
- `Mailgun.Path.V5.Accounts.SubaccountId` (struct)
- `Mailgun.Path.V5.Accounts.SubaccountId.IpPool` (struct)
- `Mailgun.Path.V5.Accounts.Subaccounts` (struct)
- `Mailgun.Path.V5.Accounts.Subaccounts.IpPools` (struct)
- `Mailgun.Path.V5.Accounts.Subaccounts.IpPools.All` (struct)
- `Mailgun.Path.V5.Sandbox` (struct)
- `Mailgun.Path.V5.Sandbox.AuthRecipients` (struct)
- `Mailgun.Path.V5.Sandbox.Email` (struct)
- `Mailgun.Path.V5.User` (struct)
- `Mailgun.Path.V5.Users` (struct)
- `Mailgun.Path.V5.Users.Me` (struct)
- `Mailgun.Region` (enum)
- `Mailgun.Signature` (struct)
- `Mailgun.Signature.Failure` (enum)
- `Mailgun.Signature.Key` (struct)
- `Mailgun.Signature.Timestamp` (struct)
- `MailgunContracts` (enum)
- `MailgunContracts.API` (struct)
- `MailgunContracts.API.Interface` (protocol)
- `MailgunContracts.API.V1` (typealias)
- `MailgunContracts.API.V2` (typealias)
- `MailgunContracts.API.V3` (typealias)
- `MailgunContracts.API.V4` (typealias)
- `MailgunContracts.API.V5` (typealias)

### Mailgun_HTTP_Client

- `Mailgun.Forwarded.Coder` (struct)
- `Mailgun.Forwarded.Stripped.Coder` (struct)
- `Mailgun.Forwarding.Call` (typealias)
- `Mailgun.Forwarding.Coproduct` (enum)
- `Mailgun.Forwarding.Coproduct.Cases` (struct)
- `Mailgun.Forwarding.Coproduct.Eliminator` (struct)
- `Mailgun.Forwarding.Coproduct.Embedding` (typealias)
- `Mailgun.Forwarding.Coproduct.Folds` (struct)
- `Mailgun.Forwarding.Coproduct.Owner` (typealias)
- `Mailgun.Forwarding.Coproduct.Prisms` (struct)
- `Mailgun.Forwarding.Embedding` (struct)
- `Mailgun.Forwarding.Embedding.Forward` (struct)
- `Mailgun.Forwarding.Forward` (enum)
- `Mailgun.Forwarding.Forward.Application` (typealias)
- `Mailgun.Forwarding.Forward.Call` (typealias)
- `Mailgun.Forwarding.Forward.Failure` (typealias)
- `Mailgun.Forwarding.Forward.Function` (typealias)
- `Mailgun.Forwarding.Forward.Input` (struct)
- `Mailgun.Forwarding.Forward.Input.Coder` (struct)
- `Mailgun.Forwarding.Forward.Input.Parameters` (typealias)
- `Mailgun.Forwarding.Forward.Output` (typealias)
- `Mailgun.Forwarding.Forward.Owner` (typealias)
- `Mailgun.Forwarding.Forward.Returned` (typealias)
- `Mailgun.Forwarding.Model` (protocol)
- `Mailgun.Forwarding.Structure` (enum)
- `Mailgun.Forwarding.Structure.Members` (typealias)
- `Mailgun.Forwarding.Structure.Operations` (typealias)
- `Mailgun.Forwarding.Structure.Owner` (typealias)
- `Mailgun.Signature.Coder` (struct)
- `MailgunContracts.API.Call` (typealias)
- `MailgunContracts.API.Coproduct` (enum)
- `MailgunContracts.API.Coproduct.Cases` (struct)
- `MailgunContracts.API.Coproduct.Eliminator` (struct)
- `MailgunContracts.API.Coproduct.Embedding` (typealias)
- `MailgunContracts.API.Coproduct.Folds` (struct)
- `MailgunContracts.API.Coproduct.Owner` (typealias)
- `MailgunContracts.API.Coproduct.Prisms` (struct)
- `MailgunContracts.API.Embedding` (struct)
- `MailgunContracts.API.Model` (protocol)
- `MailgunContracts.API.Structure` (enum)
- `MailgunContracts.API.Structure.Members` (typealias)
- `MailgunContracts.API.Structure.Operations` (typealias)
- `MailgunContracts.API.Structure.Owner` (typealias)
- `MailgunContracts.API.Structure.v1` (enum)
- `MailgunContracts.API.Structure.v1.Owner` (typealias)
- `MailgunContracts.API.Structure.v1.Value` (typealias)
- `MailgunContracts.API.Structure.v2` (enum)
- `MailgunContracts.API.Structure.v2.Owner` (typealias)
- `MailgunContracts.API.Structure.v2.Value` (typealias)
- `MailgunContracts.API.Structure.v3` (enum)
- `MailgunContracts.API.Structure.v3.Owner` (typealias)
- `MailgunContracts.API.Structure.v3.Value` (typealias)
- `MailgunContracts.API.Structure.v4` (enum)
- `MailgunContracts.API.Structure.v4.Owner` (typealias)
- `MailgunContracts.API.Structure.v4.Value` (typealias)
- `MailgunContracts.API.Structure.v5` (enum)
- `MailgunContracts.API.Structure.v5.Owner` (typealias)
- `MailgunContracts.API.Structure.v5.Value` (typealias)

## Operations

### `Mailgun.Forwarding`

- `forward(_:)`: `POST /`

### `MailgunContracts1.V3`

- `messages(domainName:_:)`: `POST /`
- `messagesMime(domainName:_:)`: `POST /`

### `MailgunContracts1.V3.Address.Parse`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`

### `MailgunContracts1.V3.Address.Platform.Threshold`

- `get()`: `GET /`

### `MailgunContracts1.V3.Address.Private.Parse`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`

### `MailgunContracts1.V3.Address.Private.Validate`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`

### `MailgunContracts1.V3.Address.Public.Threshold`

- `get()`: `GET /`

### `MailgunContracts1.V3.Address.Validate`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`

### `MailgunContracts1.V3.Aggregates.Countries`

- `get(domain:)`: `GET /`

### `MailgunContracts1.V3.Aggregates.Devices`

- `get(domain:)`: `GET /`

### `MailgunContracts1.V3.Aggregates.Providers`

- `get(domain:)`: `GET /`

### `MailgunContracts1.V3.Bounces`

- `get(domainName:address:)`: `GET /`
- `delete(domainName:address:)`: `DELETE /`
- `list(domainName:_:)`: `GET /`
- `create(domainName:_:)`: `POST /`
- `clear(domainName:)`: `DELETE /`

### `MailgunContracts1.V3.Bounces.Import`

- `create(domainName:_:)`: `POST /`

### `MailgunContracts1.V3.Complaints`

- `get(domainName:address:)`: `GET /`
- `delete(domainName:address:)`: `DELETE /`
- `list(domainName:_:)`: `GET /`
- `create(domainName:_:)`: `POST /`
- `clear(domainName:)`: `DELETE /`

### `MailgunContracts1.V3.Complaints.Import`

- `create(domainName:_:)`: `POST /`

### `MailgunContracts1.V3.Domains`

- `delete(name:)`: `DELETE /`

### `MailgunContracts1.V3.Domains.All.DynamicPools.Enroll`

- `create(_:)`: `POST /`

### `MailgunContracts1.V3.Domains.Credentials`

- `list(domainName:_:)`: `GET /`
- `create(domainName:_:)`: `POST /`
- `delete(domainName:)`
- `replace(domainName:spec:_:)`: `PUT /`
- `delete(domainName:spec:)`

### `MailgunContracts1.V3.Domains.DkimAuthority`

- `replace(name:_:)`: `PUT /`

### `MailgunContracts1.V3.Domains.DkimSelector`

- `replace(name:_:)`: `PUT /`

### `MailgunContracts1.V3.Domains.DynamicPools`

- `create(name:_:)`: `POST /`
- `delete(name:_:)`: `DELETE /`

### `MailgunContracts1.V3.Domains.DynamicPools.Assignable`

- `get(_:)`: `GET /`

### `MailgunContracts1.V3.Domains.Ips`

- `delete(name:ip:_:)`: `DELETE /`

### `MailgunContracts1.V3.Domains.Limits.Tag`

- `get(domain:)`: `GET /`

### `MailgunContracts1.V3.Domains.Messages`

- `get(domainName:storageKey:)`: `GET /`
- `update(domainName:storageKey:_:)`: `POST /`

### `MailgunContracts1.V3.Domains.Pool`

- `delete(name:ip:_:)`: `DELETE /`

### `MailgunContracts1.V3.Domains.SendingQueues`

- `get(name:)`: `GET /`

### `MailgunContracts1.V3.Domains.Tag.Countries`

- `get(domain:)`: `GET /`

### `MailgunContracts1.V3.Domains.Tag.Devices`

- `get(domain:)`: `GET /`

### `MailgunContracts1.V3.Domains.Tag.Providers`

- `get(domain:)`: `GET /`

### `MailgunContracts1.V3.Domains.Tracking`

- `get(name:)`: `GET /`

### `MailgunContracts1.V3.Domains.Tracking.Click`

- `replace(name:_:)`: `PUT /`

### `MailgunContracts1.V3.Domains.Tracking.Open`

- `replace(name:_:)`: `PUT /`

### `MailgunContracts1.V3.Domains.Tracking.Unsubscribe`

- `replace(name:_:)`: `PUT /`

### `MailgunContracts1.V3.Domains.Webhooks`

- `get(domain:)`
- `create(domain:_:)`: `POST /`
- `get(domainName:webhookName:)`
- `replace(domainName:webhookName:_:)`: `PUT /`
- `delete(domainName:webhookName:)`: `DELETE /`

### `MailgunContracts1.V3.DynamicPools`

- `get()`: `GET /`
- `update(poolName:ip:)`
- `update(poolName:_:)`

### `MailgunContracts1.V3.DynamicPools.All`

- `create(_:)`: `POST /`
- `delete()`: `DELETE /`

### `MailgunContracts1.V3.Envelopes`

- `delete(domainName:)`: `DELETE /`

### `MailgunContracts1.V3.Events`

- `get(domainName:_:)`: `GET /`

### `MailgunContracts1.V3.Forwards`

- `get(id:)`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`
- `get(_:)`
- `create(_:)`: `POST /`

### `MailgunContracts1.V3.IpPools`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `get(poolId:)`: `GET /`
- `update(poolId:_:)`: `PATCH /`
- `delete(poolId:_:)`: `DELETE /`
- `ipsJson(poolId:_:)`: `POST /`

### `MailgunContracts1.V3.IpPools.Delegate`

- `replace(poolId:_:)`: `PUT /`
- `delete(poolId:_:)`: `DELETE /`

### `MailgunContracts1.V3.IpPools.Domains`

- `get(poolId:_:)`: `GET /`

### `MailgunContracts1.V3.IpPools.Ips`

- `replace(poolId:ip:)`: `PUT /`
- `delete(poolId:ip:)`: `DELETE /`

### `MailgunContracts1.V3.IpWarmups`

- `get(_:)`
- `get(addr:)`
- `update(addr:)`: `POST /`
- `delete(addr:)`: `DELETE /`

### `MailgunContracts1.V3.Ips`

- `list(_:)`: `GET /`
- `get(ip:)`: `GET /`
- `ipBand(addr:_:)`: `POST /`

### `MailgunContracts1.V3.Ips.Account.Settings`

- `get()`: `GET /`
- `update(_:)`: `PATCH /`

### `MailgunContracts1.V3.Ips.Details.All`

- `list(_:)`: `GET /`

### `MailgunContracts1.V3.Ips.Domain`

- `get(name:)`: `GET /`
- `update(name:_:)`: `PATCH /`

### `MailgunContracts1.V3.Ips.Domains`

- `list(ip:_:)`: `GET /`
- `create(ip:)`: `POST /`
- `delete(ip:_:)`: `DELETE /`

### `MailgunContracts1.V3.Ips.Request.New`

- `get()`: `GET /`
- `create()`: `POST /`

### `MailgunContracts1.V3.Ips.Subaccounts`

- `update()`: `PATCH /`

### `MailgunContracts1.V3.Lists`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `membersJson(listAddress:_:)`: `POST /`
- `membersCsv(listAddress:_:)`: `POST /`
- `get(listAddress:)`: `GET /`
- `replace(listAddress:_:)`: `PUT /`
- `delete(listAddress:)`: `DELETE /`

### `MailgunContracts1.V3.Lists.Members`

- `list(listAddress:_:)`: `GET /`
- `create(listAddress:_:)`: `POST /`
- `get(listAddress:memberAddress:)`: `GET /`
- `replace(listAddress:memberAddress:_:)`: `PUT /`
- `delete(listAddress:memberAddress:)`: `DELETE /`

### `MailgunContracts1.V3.Lists.Members.Pages`

- `get(listAddress:_:)`: `GET /`

### `MailgunContracts1.V3.Lists.Pages`

- `get(_:)`: `GET /`

### `MailgunContracts1.V3.Lists.Validate`

- `get(listId:_:)`: `GET /`
- `create(listId:_:)`: `POST /`
- `delete(listId:_:)`: `DELETE /`

### `MailgunContracts1.V3.Routes`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `replace(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `MailgunContracts1.V3.Routes.Match`

- `get(_:)`: `GET /`

### `MailgunContracts1.V3.Stats.Filter`

- `get(_:)`: `GET /`

### `MailgunContracts1.V3.Stats.Total`

- `get(_:)`
- `get(domain:_:)`

### `MailgunContracts1.V3.Stats.Total.Domains`

- `get(_:)`: `GET /`

### `MailgunContracts1.V3.Tag`

- `get(domain:_:)`: `GET /`
- `replace(domain:_:)`: `PUT /`
- `delete(domain:_:)`: `DELETE /`

### `MailgunContracts1.V3.Tag.Stats`

- `get(domain:_:)`: `GET /`

### `MailgunContracts1.V3.Tag.Stats.Aggregates`

- `get(domain:_:)`: `GET /`

### `MailgunContracts1.V3.Tags`

- `get(domain:_:)`: `GET /`

### `MailgunContracts1.V3.Templates`

- `get(domainName:_:)`
- `create(domainName:_:)`: `POST /`
- `delete(domainName:)`
- `get(domainName:templateName:_:)`
- `replace(domainName:templateName:_:)`: `PUT /`
- `delete(domainName:templateName:)`

### `MailgunContracts1.V3.Templates.Copy`

- `replace(domainName:templateName:_:)`: `PUT /`

### `MailgunContracts1.V3.Templates.Rename`

- `replace(domainName:templateName:newTemplateName:)`: `PUT /`

### `MailgunContracts1.V3.Templates.Versions`

- `get(domainName:templateName:_:)`
- `create(domainName:templateName:_:)`: `POST /`
- `get(domainName:templateName:versionName:)`
- `replace(domainName:templateName:versionName:_:)`: `PUT /`
- `delete(domainName:templateName:versionName:)`: `DELETE /`

### `MailgunContracts1.V3.Templates.Versions.Copy`

- `replace(domainName:templateName:versionName:newVersionName:_:)`: `PUT /`

### `MailgunContracts1.V3.Unsubscribes`

- `get(domainName:address:)`: `GET /`
- `delete(domainName:address:)`: `DELETE /`
- `list(domainName:_:)`: `GET /`
- `create(domainName:_:)`: `POST /`
- `clear(domainName:)`: `DELETE /`

### `MailgunContracts1.V3.Unsubscribes.Import`

- `create(domainName:_:)`: `POST /`

### `MailgunContracts1.V3.Whitelists`

- `get(domainName:value:)`
- `delete(domainName:value:)`
- `get(domainName:_:)`
- `create(domainName:_:)`: `POST /`
- `delete(domainName:)`

### `MailgunContracts1.V3.Whitelists.Import`

- `create(domainName:_:)`: `POST /`

### `MailgunContracts2.V1.Alerts.Email.Test`

- `create(_:)`: `POST /`

### `MailgunContracts2.V1.Alerts.Events`

- `get()`: `GET /`

### `MailgunContracts2.V1.Alerts.Settings`

- `get()`: `GET /`

### `MailgunContracts2.V1.Alerts.Settings.Events`

- `create(_:)`: `POST /`
- `replace(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `MailgunContracts2.V1.Alerts.Settings.Slack`

- `replace(_:)`: `PUT /`
- `delete()`: `DELETE /`

### `MailgunContracts2.V1.Alerts.Settings.Webhooks.SigningKey`

- `replace()`: `PUT /`

### `MailgunContracts2.V1.Alerts.Slack.Channels`

- `get(id:)`
- `get(_:)`

### `MailgunContracts2.V1.Alerts.Slack.Oauth`

- `delete()`: `DELETE /`

### `MailgunContracts2.V1.Alerts.Slack.Test`

- `create(_:)`: `POST /`

### `MailgunContracts2.V1.Alerts.Webhooks.Test`

- `create(_:)`: `POST /`

### `MailgunContracts2.V1.Analytics.Logs`

- `create(_:)`: `POST /`

### `MailgunContracts2.V1.Analytics.Metrics`

- `create(_:)`: `POST /`

### `MailgunContracts2.V1.Analytics.Tags`

- `create(_:)`: `POST /`
- `replace(_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `MailgunContracts2.V1.Analytics.Tags.Limits`

- `get()`: `GET /`

### `MailgunContracts2.V1.Analytics.Usage.Metrics`

- `create(_:)`: `POST /`

### `MailgunContracts2.V1.Dkim.Keys`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`
- `delete(_:)`: `DELETE /`

### `MailgunContracts2.V1.DkimManagement.Domains`

- `rotate(name:)`: `POST /`

### `MailgunContracts2.V1.DkimManagement.Domains.Rotation`

- `replace(name:_:)`: `PUT /`

### `MailgunContracts2.V1.DynamicPools.Domains`

- `get(_:)`: `GET /`

### `MailgunContracts2.V1.DynamicPools.Domains.History`

- `get(name:)`: `GET /`

### `MailgunContracts2.V1.DynamicPools.Domains.Override`

- `replace(name:_:)`: `PUT /`
- `delete(name:)`: `DELETE /`

### `MailgunContracts2.V1.DynamicPools.Domains.Preview`

- `get(name:)`: `GET /`

### `MailgunContracts2.V1.DynamicPools.History`

- `get(_:)`: `GET /`

### `MailgunContracts2.V1.Keys`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `delete(keyId:)`: `DELETE /`

### `MailgunContracts2.V1.Keys.Public`

- `create()`: `POST /`

### `MailgunContracts2.V1.Thresholds.Alerts.Send`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `get(name:)`: `GET /`
- `replace(name:_:)`: `PUT /`
- `delete(name:)`: `DELETE /`

### `MailgunContracts2.V1.Thresholds.Hits`

- `get()`: `GET /`

### `MailgunContracts2.V1.Thresholds.Limits`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `get(name:)`: `GET /`
- `replace(name:_:)`: `PUT /`
- `delete(name:)`: `DELETE /`

### `MailgunContracts2.V1.Webhooks`

- `get(_:)`
- `create(_:)`: `POST /`
- `delete(_:)`
- `get(webhookId:)`
- `replace(webhookId:_:)`: `PUT /`
- `delete(webhookId:)`

### `MailgunContracts2.V2.BounceClassification.Metrics`

- `create(_:)`: `POST /`

### `MailgunContracts2.V2.IpWhitelist`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `replace(_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `MailgunContracts2.V2.Thresholds.Limits`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `get(metric:)`: `GET /`
- `replace(metric:_:)`: `PUT /`
- `delete(metric:)`: `DELETE /`

### `MailgunContracts2.V2.Thresholds.LimitsPrimary`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `replace(_:)`: `PUT /`
- `delete()`: `DELETE /`

### `MailgunContracts2.V2.X509`

- `update(domain:)`: `POST /`
- `replace(domain:)`: `PUT /`

### `MailgunContracts2.V2.X509.Status`

- `get(domain:)`: `GET /`

### `MailgunContracts2.V4.Address.Validate`

- `get(_:)`: `GET /`

### `MailgunContracts2.V4.Address.Validate.Bulk`

- `get(listId:_:)`
- `update(listId:_:)`: `POST /`
- `delete(listId:_:)`: `DELETE /`
- `options(listId:_:)`
- `get(_:)`
- `options(_:)`

### `MailgunContracts2.V4.Address.Validate.Jobs`

- `get(_:)`: `GET /`

### `MailgunContracts2.V4.Address.Validate.Preview`

- `get(listId:)`: `GET /`
- `update(listId:)`: `POST /`
- `replace(listId:)`: `PUT /`
- `delete(listId:)`: `DELETE /`
- `get()`: `GET /`

### `MailgunContracts2.V4.Domains`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(name:)`: `GET /`
- `replace(name:_:)`: `PUT /`

### `MailgunContracts2.V4.Domains.Keys`

- `get(authorityName:)`: `GET /`

### `MailgunContracts2.V4.Domains.Keys.Activate`

- `replace(authorityName:selector:)`: `PUT /`

### `MailgunContracts2.V4.Domains.Keys.Deactivate`

- `replace(authorityName:selector:)`: `PUT /`

### `MailgunContracts2.V4.Domains.Verify`

- `replace(name:)`: `PUT /`

### `MailgunContracts2.V4.Domains.Webhooks`

- `create(domain:_:)`: `POST /`
- `replace(domain:_:)`: `PUT /`
- `delete(domain:_:)`: `DELETE /`

### `MailgunContracts2.V4.Templates`

- `get(_:)`
- `create(_:)`: `POST /`
- `delete()`: `DELETE /`
- `get(templateName:_:)`
- `replace(templateName:_:)`: `PUT /`
- `delete(templateName:)`: `DELETE /`

### `MailgunContracts2.V4.Templates.Copy`

- `replace(templateName:_:)`: `PUT /`

### `MailgunContracts2.V4.Templates.Rename`

- `replace(templateName:newTemplateName:)`: `PUT /`

### `MailgunContracts2.V4.Templates.Versions`

- `get(templateName:_:)`
- `create(templateName:_:)`: `POST /`
- `get(templateName:versionName:)`
- `replace(templateName:versionName:_:)`: `PUT /`
- `delete(templateName:versionName:)`: `DELETE /`

### `MailgunContracts2.V4.Templates.Versions.Copy`

- `replace(templateName:versionName:newVersionName:_:)`: `PUT /`

### `MailgunContracts2.V5.Accounts`

- `replace(_:)`: `PUT /`

### `MailgunContracts2.V5.Accounts.Features`

- `replace(_:)`: `PUT /`

### `MailgunContracts2.V5.Accounts.HttpSigningKey`

- `get()`: `GET /`
- `create()`: `POST /`

### `MailgunContracts2.V5.Accounts.Limit.Custom.Enable`

- `replace()`: `PUT /`

### `MailgunContracts2.V5.Accounts.Limit.Custom.Monthly`

- `get()`: `GET /`
- `replace(_:)`: `PUT /`
- `delete()`: `DELETE /`

### `MailgunContracts2.V5.Accounts.ResendActivationEmail`

- `create()`: `POST /`

### `MailgunContracts2.V5.Accounts.Subaccounts`

- `get(subaccountId:)`
- `get(_:)`
- `create(_:)`: `POST /`
- `delete(_:)`: `DELETE /`
- `disable(subaccountId:_:)`: `POST /`
- `enable(subaccountId:)`: `POST /`

### `MailgunContracts2.V5.Accounts.Subaccounts.Features`

- `replace(subaccountId:_:)`: `PUT /`

### `MailgunContracts2.V5.Accounts.Subaccounts.IpPool`

- `replace(subaccountId:)`: `PUT /`
- `delete(subaccountId:_:)`: `DELETE /`

### `MailgunContracts2.V5.Accounts.Subaccounts.IpPools.All`

- `list()`: `GET /`

### `MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly`

- `get(subaccountId:)`: `GET /`
- `replace(subaccountId:_:)`: `PUT /`
- `delete(subaccountId:)`: `DELETE /`

### `MailgunContracts2.V5.Sandbox.AuthRecipients`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `delete(email:)`: `DELETE /`

### `MailgunContracts2.V5.Users`

- `get(_:)`
- `get(userId:)`

### `MailgunContracts2.V5.Users.Me`

- `get()`: `GET /`

## Laws

- `Mailgun.API.Laws.answers(_:_:at:as:)`
- `Mailgun.API.Laws.reads(_:)`

## Left out

`Mailgun Arguments` offers the generated contract as MCP tools (`ModelContextProtocol.Server.Tool.tools(of:)`) and as subcommands (`Command.Invocation.parse(_:of:name:)`). The arguments of a call are one JSON object: each value in the path under Mailgun's name for it, and `query`, `headers` and `request`. Left out of the tools and subcommands:

- `POST /v3/{domain_name}/messages.mime`, since it takes a file.
- `POST /v4/address/validate/bulk/{list_id}`, since it takes a file.
- Attachments and inline files of a sent message: `POST /v3/{domain_name}/messages` is offered without them.
