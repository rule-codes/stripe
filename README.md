# stripe

Use this package when a program takes payments through Stripe and sends its requests over http-client. Start from `Stripe.Client(key:client:)`: `open(_:)` asks Stripe for a Checkout payment page or for a customer portal page and answers the address to send the customer to. What is sent and what a webhook delivers are the values of stripe-api, which this package builds on; to check a delivery's signature and read its event you need only that package.

## Laws

- `Stripe.Client.open(_:)` sends `POST https://api.stripe.com/v1/checkout/sessions` for a `Stripe.API.Checkout.Session.Create` and `POST https://api.stripe.com/v1/billing_portal/sessions` for a `Stripe.API.Billing.Portal.Session`, with the value's form encoded as `application/x-www-form-urlencoded` and the key as a bearer `Authorization` field. The key goes nowhere else.
- It answers the `url` of Stripe's answer, and only an `https` address. An answer that is not JSON, has no `url`, or has another scheme fails with `malformed`.
- Any status but 200 fails with `refused` and that status. A send that fails is `unreachable`. A key that cannot be a field value fails with `unsendable` before anything is sent.
- No version header is sent, so the account's own API version applies.
