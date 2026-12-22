# mailgun

Mailgun's API on the rule.codes stack

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/mailgun", branch: "main")`
- `.product(name: "Mailgun", package: "mailgun")`
- `.product(name: "Mailgun HTTP Client", package: "mailgun")`
- `.product(name: "Mailgun Sender", package: "mailgun")`
- `.product(name: "Mailgun Test Support", package: "mailgun")`

## Products

- `Mailgun` (library)
- `Mailgun HTTP Client` (library)
- `Mailgun Sender` (library)
- `Mailgun Test Support` (library)

## Traits

- `HTTPClient`
- `Mail`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Mailgun

- `Mailgun` (enum)
- `Mailgun.API` (struct)
- `Mailgun.API.Interface` (protocol)
- `Mailgun.Acknowledgement` (struct)
- `Mailgun.Attachment` (struct)
- `Mailgun.Bounce` (struct)
- `Mailgun.Bounce.Code` (struct)
- `Mailgun.Bounces` (struct)
- `Mailgun.Bounces.Interface` (protocol)
- `Mailgun.Complaint` (struct)
- `Mailgun.Complaints` (struct)
- `Mailgun.Complaints.Interface` (protocol)
- `Mailgun.Error` (struct)
- `Mailgun.Failure` (enum)
- `Mailgun.Failure.Refusal` (struct)
- `Mailgun.Failure.Refusal.Body` (typealias)
- `Mailgun.Failure.Refusal.Buffer` (typealias)
- `Mailgun.Failure.Refusal.Failure` (typealias)
- `Mailgun.Failure.Refusal.Input` (typealias)
- `Mailgun.Failure.Refusal.Output` (typealias)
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
- `Mailgun.Message` (struct)
- `Mailgun.Message.Body` (struct)
- `Mailgun.Message.Body.Body` (typealias)
- `Mailgun.Message.Body.Buffer` (typealias)
- `Mailgun.Message.Body.Failure` (typealias)
- `Mailgun.Message.Body.Input` (typealias)
- `Mailgun.Message.Body.Output` (typealias)
- `Mailgun.Message.Clicks` (enum)
- `Mailgun.Message.Fields` (struct)
- `Mailgun.Message.Fields.Buffer` (typealias)
- `Mailgun.Message.Fields.Failure` (typealias)
- `Mailgun.Message.Fields.Input` (typealias)
- `Mailgun.Message.Fields.Output` (typealias)
- `Mailgun.Message.ID` (struct)
- `Mailgun.Message.Queued` (struct)
- `Mailgun.Messages` (struct)
- `Mailgun.Messages.Interface` (protocol)
- `Mailgun.Page` (struct)
- `Mailgun.Paging` (struct)
- `Mailgun.Region` (enum)
- `Mailgun.Setting` (enum)
- `Mailgun.Signature` (struct)
- `Mailgun.Signature.Failure` (enum)
- `Mailgun.Signature.Key` (struct)
- `Mailgun.Suppressions` (enum)
- `Mailgun.Suppressions.API` (struct)
- `Mailgun.Suppressions.API.Interface` (protocol)
- `Mailgun.Suppressions.Page` (struct)
- `Mailgun.Suppressions.Pivot` (struct)
- `Mailgun.Tag` (struct)
- `Mailgun.Unsubscribe` (struct)
- `Mailgun.Unsubscribes` (struct)
- `Mailgun.Unsubscribes.Interface` (protocol)
- `Mailgun.Validation` (struct)
- `Mailgun.Validation.Engagement` (struct)
- `Mailgun.Validation.Engagement.Behavior` (struct)
- `Mailgun.Validation.Reason` (struct)
- `Mailgun.Validation.Result` (struct)
- `Mailgun.Validation.Risk` (struct)
- `Mailgun.Validations` (struct)
- `Mailgun.Validations.Interface` (protocol)

### Mailgun_HTTP_Client

- `Mailgun.Key.Error` (struct)

### Mailgun_Test_Support

- `Mailgun.API.Laws` (enum)

## Operations

### `Mailgun.Bounces`

- `list(domain:_:)`: `GET /`
- `retrieve(domain:address:)`: `GET /`
- `add(domain:_:)`: `POST /`
- `delete(domain:address:)`: `DELETE /`
- `clear(domain:)`: `DELETE /`

### `Mailgun.Complaints`

- `list(domain:_:)`: `GET /`
- `retrieve(domain:address:)`: `GET /`
- `add(domain:_:)`: `POST /`
- `delete(domain:address:)`: `DELETE /`
- `clear(domain:)`: `DELETE /`

### `Mailgun.Forwarding`

- `forward(_:)`: `POST /`

### `Mailgun.Messages`

- `send(domain:_:)`: `POST /`

### `Mailgun.Unsubscribes`

- `list(domain:_:)`: `GET /`
- `retrieve(domain:address:)`: `GET /`
- `add(domain:_:)`: `POST /`
- `delete(domain:address:)`: `DELETE /`
- `clear(domain:)`: `DELETE /`

### `Mailgun.Validations`

- `validate(_:)`: `GET /`

## Laws

- `Mailgun.API.Laws.answers(_:_:at:as:)`
- `Mailgun.API.Laws.reads(_:)`
