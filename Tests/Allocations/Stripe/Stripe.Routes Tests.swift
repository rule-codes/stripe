#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router
    import Stripe
    import Testing

    extension Allocations {
        @Test
        func `Stripe.Billing.Meter.Events.Create.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Billing.Meter.Events.Create.route", expected: 11) { Benchmark.consume(Stripe.Billing.Meter.Events.Create.route) }
        }

        @Test
        func `Stripe.Billing.Portal.Sessions.Create.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Billing.Portal.Sessions.Create.route", expected: 9) { Benchmark.consume(Stripe.Billing.Portal.Sessions.Create.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.Create.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Checkout.Sessions.Create.route", expected: 11) { Benchmark.consume(Stripe.Checkout.Sessions.Create.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.List.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Checkout.Sessions.List.route", expected: 9) { Benchmark.consume(Stripe.Checkout.Sessions.List.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.Retrieve.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Checkout.Sessions.Retrieve.route", expected: 11) { Benchmark.consume(Stripe.Checkout.Sessions.Retrieve.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.Update.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Checkout.Sessions.Update.route", expected: 11) { Benchmark.consume(Stripe.Checkout.Sessions.Update.route) }
        }

        @Test
        func `Stripe.Disputes.List.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Disputes.List.route", expected: 9) { Benchmark.consume(Stripe.Disputes.List.route) }
        }

        @Test
        func `Stripe.Refunds.List.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Refunds.List.route", expected: 9) { Benchmark.consume(Stripe.Refunds.List.route) }
        }

        @Test
        func `Stripe.Webhook.Deliver.route builds its route`() {
            // CEILING: http-router's HTTP.Route keeps its parse and serialize as closures; each part of the route allocates its context.
            Self.record("Stripe.Webhook.Deliver.route", expected: 10) { Benchmark.consume(Stripe.Webhook.Deliver.route) }
        }
    }
#endif
