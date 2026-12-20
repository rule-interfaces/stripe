# stripe

Use this package when a program takes payments through Stripe and sends its requests over http-client.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/stripe", branch: "main")`
- `.product(name: "Stripe", package: "stripe")`
- `.product(name: "Stripe HTTP Client", package: "stripe")`
- `.product(name: "Stripe Test Support", package: "stripe")`
- `.product(name: "Stripe Licensing", package: "stripe")`

## Products

- `Stripe` (library)
- `Stripe HTTP Client` (library)
- `Stripe Test Support` (library)
- `Stripe Licensing` (library)

## Traits

- `HTTPClient`
- `Licensing`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Stripe

- `Stripe` (enum)
- `Stripe.API` (struct)
- `Stripe.API.Interface` (protocol)
- `Stripe.Account` (struct)
- `Stripe.Account.Create` (struct)
- `Stripe.Account.Create.Capabilities` (struct)
- `Stripe.Account.Create.Capability` (struct)
- `Stripe.Account.Kind` (enum)
- `Stripe.Account.Link` (struct)
- `Stripe.Account.Link.Create` (struct)
- `Stripe.Account.Link.Kind` (enum)
- `Stripe.Account.Links` (struct)
- `Stripe.Account.Links.Interface` (protocol)
- `Stripe.Accounts` (struct)
- `Stripe.Accounts.Interface` (protocol)
- `Stripe.Billing` (enum)
- `Stripe.Billing.API` (struct)
- `Stripe.Billing.API.Interface` (protocol)
- `Stripe.Billing.Meter` (enum)
- `Stripe.Billing.Meter.API` (struct)
- `Stripe.Billing.Meter.API.Interface` (protocol)
- `Stripe.Billing.Meter.Event` (struct)
- `Stripe.Billing.Meter.Event.Create` (struct)
- `Stripe.Billing.Meter.Events` (struct)
- `Stripe.Billing.Meter.Events.Interface` (protocol)
- `Stripe.Billing.Portal` (enum)
- `Stripe.Billing.Portal.API` (struct)
- `Stripe.Billing.Portal.API.Interface` (protocol)
- `Stripe.Billing.Portal.Session` (struct)
- `Stripe.Billing.Portal.Session.Create` (struct)
- `Stripe.Billing.Portal.Sessions` (struct)
- `Stripe.Billing.Portal.Sessions.Interface` (protocol)
- `Stripe.Charge` (struct)
- `Stripe.Checkout` (enum)
- `Stripe.Checkout.API` (struct)
- `Stripe.Checkout.API.Interface` (protocol)
- `Stripe.Checkout.Session` (struct)
- `Stripe.Checkout.Session.Create` (struct)
- `Stripe.Checkout.Session.Create.Collection` (enum)
- `Stripe.Checkout.Session.Create.Creation` (enum)
- `Stripe.Checkout.Session.Create.Destination` (struct)
- `Stripe.Checkout.Session.Create.Field` (struct)
- `Stripe.Checkout.Session.Create.Field.Kind` (enum)
- `Stripe.Checkout.Session.Create.Field.Label` (struct)
- `Stripe.Checkout.Session.Create.Field.Label.Kind` (enum)
- `Stripe.Checkout.Session.Create.Item` (struct)
- `Stripe.Checkout.Session.Create.Item.Price` (struct)
- `Stripe.Checkout.Session.Create.Item.Price.Product` (struct)
- `Stripe.Checkout.Session.Create.Item.Price.Recurring` (struct)
- `Stripe.Checkout.Session.Create.Item.Price.Recurring.Interval` (enum)
- `Stripe.Checkout.Session.Create.Subscription` (struct)
- `Stripe.Checkout.Session.Create.Toggle` (struct)
- `Stripe.Checkout.Session.Details` (struct)
- `Stripe.Checkout.Session.Expansion` (enum)
- `Stripe.Checkout.Session.Field` (struct)
- `Stripe.Checkout.Session.Field.Text` (struct)
- `Stripe.Checkout.Session.ID` (struct)
- `Stripe.Checkout.Session.Mode` (enum)
- `Stripe.Checkout.Session.Page` (struct)
- `Stripe.Checkout.Session.Paid` (enum)
- `Stripe.Checkout.Session.Status` (enum)
- `Stripe.Checkout.Session.Totals` (struct)
- `Stripe.Checkout.Session.Update` (struct)
- `Stripe.Checkout.Sessions` (struct)
- `Stripe.Checkout.Sessions.Interface` (protocol)
- `Stripe.Connect` (enum)
- `Stripe.Connect.API` (struct)
- `Stripe.Connect.API.Interface` (protocol)
- `Stripe.Currency` (struct)
- `Stripe.Customer` (struct)
- `Stripe.Dispute` (struct)
- `Stripe.Dispute.Page` (typealias)
- `Stripe.Disputes` (struct)
- `Stripe.Disputes.Interface` (protocol)
- `Stripe.Each` (struct)
- `Stripe.Error` (struct)
- `Stripe.Error.Envelope` (struct)
- `Stripe.Event` (struct)
- `Stripe.Event.Data` (struct)
- `Stripe.Event.Kind` (enum)
- `Stripe.Event.Object` (struct)
- `Stripe.Event.Object.Coder` (struct)
- `Stripe.Event.Object.Coder.Buffer` (typealias)
- `Stripe.Event.Object.Coder.Failure` (typealias)
- `Stripe.Event.Object.Coder.Input` (typealias)
- `Stripe.Event.Object.Coder.Output` (typealias)
- `Stripe.Expandable` (enum)
- `Stripe.Expandable.Coder` (struct)
- `Stripe.Expandable.Coder.Buffer` (typealias)
- `Stripe.Expandable.Coder.Failure` (typealias)
- `Stripe.Expandable.Coder.Input` (typealias)
- `Stripe.Expandable.Coder.Output` (typealias)
- `Stripe.Failure` (enum)
- `Stripe.Failure.Refusal` (struct)
- `Stripe.Failure.Refusal.Body` (typealias)
- `Stripe.Failure.Refusal.Buffer` (typealias)
- `Stripe.Failure.Refusal.Failure` (typealias)
- `Stripe.Failure.Refusal.Input` (typealias)
- `Stripe.Failure.Refusal.Output` (typealias)
- `Stripe.Idempotency` (enum)
- `Stripe.Idempotency.Key` (struct)
- `Stripe.Identifier` (struct)
- `Stripe.Invoice` (struct)
- `Stripe.Invoice.Details` (struct)
- `Stripe.Invoice.Parent` (struct)
- `Stripe.List` (struct)
- `Stripe.Listed` (protocol)
- `Stripe.Mode` (enum)
- `Stripe.Page` (struct)
- `Stripe.Paging` (protocol)
- `Stripe.Payment` (enum)
- `Stripe.Payment.Intent` (struct)
- `Stripe.Payment.Link` (struct)
- `Stripe.Price` (struct)
- `Stripe.Refund` (struct)
- `Stripe.Refund.Expansion` (enum)
- `Stripe.Refund.Page` (struct)
- `Stripe.Refund.Status` (enum)
- `Stripe.Refunds` (struct)
- `Stripe.Refunds.Interface` (protocol)
- `Stripe.Subscription` (struct)
- `Stripe.Subscription.Status` (enum)
- `Stripe.Subscriptions` (struct)
- `Stripe.Subscriptions.Interface` (protocol)
- `Stripe.Tax` (enum)
- `Stripe.Tax.Code` (struct)
- `Stripe.Transfer` (struct)
- `Stripe.Transfer.Create` (struct)
- `Stripe.Transfers` (struct)
- `Stripe.Transfers.Interface` (protocol)
- `Stripe.Version` (struct)
- `Stripe.Webhook` (struct)
- `Stripe.Webhook.Failure` (enum)
- `Stripe.Webhook.Interface` (protocol)
- `Stripe.Webhook.Signature` (struct)

### Stripe_Test_Support

- `Stripe.API.Laws` (enum)

## Operations

### `Stripe.Account.Links`

- `create(_:)`: `POST /`

### `Stripe.Accounts`

- `create(_:key:)`: `POST /`
- `retrieve(id:)`: `GET /`

### `Stripe.Billing.Meter.Events`

- `create(_:key:)`: `POST /`

### `Stripe.Billing.Portal.Sessions`

- `create(_:)`: `POST /`

### `Stripe.Checkout.Sessions`

- `update(id:_:)`: `POST /`
- `create(_:key:)`: `POST /`
- `retrieve(id:expand:)`: `GET /`
- `list(_:)`: `GET /`

### `Stripe.Coupons`

- `retrieve(id:)`: `GET /`

### `Stripe.Customers`

- `update(id:_:)`: `POST /`
- `create(_:key:)`: `POST /`
- `retrieve(id:)`: `GET /`

### `Stripe.Disputes`

- `list(_:)`: `GET /`

### `Stripe.Payment.Intents`

- `confirm(id:_:)`: `POST /`
- `create(_:key:)`: `POST /`
- `retrieve(id:)`: `GET /`

### `Stripe.Payment.Methods`

- `attach(id:_:)`: `POST /`
- `retrieve(id:)`: `GET /`
- `list(customer:_:)`: `GET /`

### `Stripe.Refunds`

- `list(_:)`: `GET /`

### `Stripe.Subscriptions`

- `retrieve(id:)`: `GET /`

### `Stripe.Transfers`

- `create(_:key:)`: `POST /`

### `Stripe.Webhook`

- `deliver(_:signature:)`: `POST /webhook`

## Laws

- `Stripe.API.Laws.answers(_:_:at:as:)`
- `Stripe.API.Laws.reads(_:)`
