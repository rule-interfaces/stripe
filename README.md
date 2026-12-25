# stripe-api

Use this package when a program takes payments through Stripe and sends its requests over http-client.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/stripe-api", branch: "main")`
- `.product(name: "Stripe", package: "stripe-api")`
- `.product(name: "Stripe HTTP Client", package: "stripe-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Stripe Test Support", package: "stripe-api")`
- `.product(name: "Stripe Licensing", package: "stripe-api")`, which needs `traits: ["Licensing"]` on the `.package` line
- `.product(name: "Stripe JS", package: "stripe-api")`, which needs `traits: ["JS"]` on the `.package` line
- `.product(name: "Stripe Traffic", package: "stripe-api")`, which needs `traits: ["Traffic"]` on the `.package` line

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Stripe` (library)
- `Stripe HTTP Client` (library)
- `Stripe Test Support` (library)
- `Stripe Licensing` (library)
- `Stripe JS` (library)
- `Stripe Traffic` (library)

## Traits

- `HTTPClient`
- `Licensing`
- `Shop`
- `JS`
- `Traffic`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `Stripe.Account.Links`

- `create(_:)`: `POST /`

### `Stripe.Accounts`

- `create(_:key:)`: `POST /`
- `retrieve(id:)`: `GET /`

### `Stripe.Balance.Transactions`

- `list(_:)`: `GET /`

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

### `Stripe.Invoices`

- `list(_:)`: `GET /`
- `retrieve(id:expand:)`: `GET /`
- `preview(_:)`: `POST /`
- `pay(id:_:)`: `POST /`

### `Stripe.Payment.Intents`

- `confirm(id:_:)`: `POST /`
- `create(_:key:)`: `POST /`
- `retrieve(id:expand:)`: `GET /`

### `Stripe.Payment.Methods`

- `attach(id:_:)`: `POST /`
- `retrieve(id:)`: `GET /`
- `list(customer:_:)`: `GET /`

### `Stripe.Prices`

- `list(_:)`: `GET /`

### `Stripe.Refunds`

- `list(_:)`: `GET /`

### `Stripe.Subscriptions`

- `update(id:_:)`: `POST /`
- `create(_:key:)`: `POST /`
- `cancel(id:)`: `DELETE /`
- `retrieve(id:expand:)`: `GET /`

### `Stripe.Transfers`

- `create(_:key:)`: `POST /`

### `Stripe.Webhook`

- `deliver(_:signature:)`: `POST /webhook`

## Laws

- `Stripe.API.Laws.answers(_:_:at:as:)`
- `Stripe.API.Laws.reads(_:)`
- `Stripe.API.Laws.recorded(_:_:at:as:)`
