import Byte
import Cardinal
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import JSON
import Operation_Walk
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a list of sessions carries its filters and the expansion of each item in the query`() throws {
        let page = Stripe.Checkout.Session.Page(
            limit: 100,
            startingAfter: "cs_test_1",
            customerDetails: .init(email: "a+b@example.com"),
            status: .complete,
            expand: [.init(.charge)]
        )
        let call = Stripe.API.Call.checkout(.sessions(.list(page)))
        let request = try Stripe.API.router.request(for: call)

        #expect(
            request.target.reference
                == "/v1/checkout/sessions?limit=100&starting_after=cs_test_1&customer_details%5Bemail%5D=a%2Bb%40example.com"
                + "&status=complete&expand%5B0%5D=data.payment_intent.latest_charge"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `the sessions of one payment are a list filtered by its payment intent`() throws {
        let call = Stripe.API.Call.checkout(.sessions(.list(.init(limit: 10, paymentIntent: "pi_1"))))

        #expect(try Stripe.API.router.request(for: call).target.reference == "/v1/checkout/sessions?limit=10&payment_intent=pi_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a session is retrieved with its latest charge expanded`() throws {
        let call = Stripe.API.Call.checkout(.sessions(.retrieve(id: "cs_test_1", expand: [.charge])))

        #expect(
            try Stripe.API.router.request(for: call).target.reference
                == "/v1/checkout/sessions/cs_test_1?expand%5B0%5D=payment_intent.latest_charge"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `an update posts the metadata to the session's own path`() throws {
        let call = Stripe.API.Call.checkout(.sessions(.update(id: "cs_test_1", .init(metadata: ["gift_wrapped": "true"]))))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/checkout/sessions/cs_test_1")
        #expect(text(request.content) == "metadata%5Bgift_wrapped%5D=true")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `refunds are listed with the charge of each expanded`() throws {
        let call = Stripe.API.Call.refunds(.list(.init(limit: 100, startingAfter: "re_1", expand: [.init(.charge)])))

        #expect(try Stripe.API.router.request(for: call).target.reference == "/v1/refunds?limit=100&starting_after=re_1&expand%5B0%5D=data.charge")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `disputes are listed by page`() throws {
        let call = Stripe.API.Call.disputes(.list(.init(limit: 100)))

        #expect(try Stripe.API.router.request(for: call).target.reference == "/v1/disputes?limit=100")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a portal session is created with the customer and the address to return to`() throws {
        let create = Stripe.Billing.Portal.Session.Create(customer: "cus_1", returnURL: try .init("https://example.com/account"))
        let call = Stripe.API.Call.billing(.portal(.sessions(.create(create))))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/billing_portal/sessions")
        #expect(text(request.content) == "customer=cus_1&return_url=https%3A%2F%2Fexample.com%2Faccount")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a subscription session writes every choice of its caller as a bracket key`() throws {
        var create = Stripe.Checkout.Session.Create.invented
        create.mode = .subscription
        create.successURL = .init(sessionAfter: try .init("https://example.com/thanks?session="))
        create.cancelURL = nil
        create.metadata = [:]
        create.lineItems[0].priceData?.recurring = .init(interval: .year)
        create.lineItems[0].priceData?.productData.taxCode = "txcd_10202003"
        create.billingAddressCollection = .required
        create.taxIDCollection = .init(enabled: true)
        create.customFields = [.init(key: "company", label: .init(type: .custom, custom: "Company"), type: .text)]
        create.subscriptionData = .init(metadata: ["sale": "grant"])
        let call = Stripe.API.Call.checkout(.sessions(.create(create, key: nil)))

        #expect(
            text(try Stripe.API.router.request(for: call).content)
                == "mode=subscription&success_url=https%3A%2F%2Fexample.com%2Fthanks%3Fsession%3D%7BCHECKOUT_SESSION_ID%7D"
                + "&line_items%5B0%5D%5Bprice_data%5D%5Bcurrency%5D=eur&line_items%5B0%5D%5Bprice_data%5D%5Bunit_amount%5D=1500"
                + "&line_items%5B0%5D%5Bprice_data%5D%5Bproduct_data%5D%5Bname%5D=Licence"
                + "&line_items%5B0%5D%5Bprice_data%5D%5Bproduct_data%5D%5Btax_code%5D=txcd_10202003"
                + "&line_items%5B0%5D%5Bprice_data%5D%5Brecurring%5D%5Binterval%5D=year&line_items%5B0%5D%5Bquantity%5D=1"
                + "&billing_address_collection=required&tax_id_collection%5Benabled%5D=true"
                + "&custom_fields%5B0%5D%5Bkey%5D=company&custom_fields%5B0%5D%5Blabel%5D%5Btype%5D=custom"
                + "&custom_fields%5B0%5D%5Blabel%5D%5Bcustom%5D=Company&custom_fields%5B0%5D%5Btype%5D=text"
                + "&subscription_data%5Bmetadata%5D%5Bsale%5D=grant"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a line item of a metered price names the price and carries no quantity`() throws {
        var create = Stripe.Checkout.Session.Create.invented
        create.mode = .subscription
        create.cancelURL = nil
        create.metadata = [:]
        create.lineItems = [.init(price: "price_1")]
        create.subscriptionData = .init(metadata: ["account": "7"])
        create.managedPayments = .init(enabled: true)
        let call = Stripe.API.Call.checkout(.sessions(.create(create, key: nil)))

        #expect(
            text(try Stripe.API.router.request(for: call).content)
                == "mode=subscription&success_url=https%3A%2F%2Fexample.com%2Fthanks&line_items%5B0%5D%5Bprice%5D=price_1"
                + "&subscription_data%5Bmetadata%5D%5Baccount%5D=7&managed_payments%5Benabled%5D=true"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a meter event is posted as a form with its identifier, and the key as a header`() throws {
        let event = Stripe.Billing.Meter.Event.Create(
            name: "ai_search_api",
            payload: ["stripe_customer_id": "cus_1", "value": "25"],
            identifier: "identifier_123",
            timestamp: 1_680_210_639
        )
        let call = Stripe.API.Call.billing(.meter(.events(.create(event, key: "identifier_123"))))
        let request = try Stripe.API.router.request(for: call)
        let body = text(request.content)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/billing/meter_events")
        #expect(body.hasPrefix("event_name=ai_search_api&"))
        #expect(body.contains("payload%5Bstripe_customer_id%5D=cus_1"))
        #expect(body.contains("payload%5Bvalue%5D=25"))
        #expect(body.hasSuffix("&identifier=identifier_123&timestamp=1680210639"))
        #expect(request.headers[Stripe.Idempotency.Key.field].first?.text == "identifier_123")
        #expect(try Stripe.API.Laws.reads(call))
        #expect(try Stripe.API.Laws.reads(.billing(.meter(.events(.create(.init(name: "a", payload: [:]), key: nil))))))
    }

    @Test
    func `a single payment asks for a customer and an invoice`() throws {
        var create = Stripe.Checkout.Session.Create.invented
        create.customerCreation = .always
        create.invoiceCreation = .init(enabled: true)
        let body = text(try Stripe.API.router.request(for: .checkout(.sessions(.create(create, key: nil)))).content)

        #expect(body.hasSuffix("&customer_creation=always&invoice_creation%5Benabled%5D=true"))
    }

    @Test
    func `a session is read with an object that is an id or the object itself`() throws {
        let plain =
            #"{"id":"cs_test_1","created":1,"livemode":false,"mode":"payment","payment_status":"paid","payment_link":"plink_1","payment_intent":"pi_1","customer":"cus_1","subscription":"sub_1","amount_total":1500,"currency":"eur","total_details":{"amount_tax":260},"customer_details":{"email":"a@example.com","name":"A"},"custom_fields":[{"key":"company","text":{"value":"A BV"}}]}"#
        let expanded =
            #"{"id":"cs_test_1","created":1,"livemode":false,"mode":"payment","payment_status":"no_payment_required","payment_intent":{"id":"pi_1","latest_charge":{"id":"ch_1","refunded":true,"disputed":false}}}"#
        let first = try Stripe.Checkout.Session(jsonString: plain)
        let second = try Stripe.Checkout.Session(jsonString: expanded)

        #expect(first.paymentStatus == .paid)
        #expect(first.paymentLink?.id == "plink_1")
        #expect(first.paymentIntent == .id("pi_1"))
        #expect(first.customer?.id == "cus_1")
        #expect(first.subscription?.id == "sub_1")
        #expect(first.amountTotal == 1_500)
        #expect(first.currency?.code == .eur)
        #expect(first.totalDetails?.amountTax == 260)
        #expect(first.customerDetails == .init(email: "a@example.com", name: "A"))
        #expect(first.customFields == [.init(key: "company", text: .init(value: "A BV"))])
        #expect(second.paymentStatus == .waived)
        #expect(second.paymentIntent?.object?.latestCharge?.object == Stripe.Charge(id: "ch_1", refunded: true, disputed: false))
        #expect(try Stripe.Checkout.Session(json: second.json) == second)
    }

    @Test
    func `a refusal without Stripe's error keeps its status`() async throws {
        let stripe = Stripe.API(sending: { _ in HTTP.Router.Response(status: .serviceUnavailable) })

        await #expect(throws: Stripe.Failure.refused(nil, .serviceUnavailable)) {
            try await stripe.checkout.sessions.retrieve(id: "cs_test_1", expand: [])
        }
        #expect(Stripe.Checkout.Session.Create.Destination(try .init("https://example.com/a"), session: "s").rawValue == "https://example.com/a?s={CHECKOUT_SESSION_ID}")
    }

    @Test
    func `the mode of a session is read from the prefix of its id`() {
        #expect(Stripe.Mode("cs_live_a1") == .live)
        #expect(Stripe.Mode("cs_test_a1") == .test)
        #expect(Stripe.Mode("pi_1") == nil)
        #expect(Stripe.Mode(livemode: true) == .live)
    }

    @Test
    func `the object of an event is read as the type its kind names`() throws {
        let body =
            #"{"id":"evt_1","type":"invoice.paid","created":1,"livemode":true,"data":{"object":{"id":"in_1","amount_paid":12100,"currency":"eur","total_excluding_tax":10000,"parent":{"subscription_details":{"subscription":"sub_1","metadata":{"sale":"grant"}}}}}}"#
        let event = try Stripe.Event(Array(body.utf8))
        let invoice = try event.object(Stripe.Invoice.self)

        #expect(event.kind == .paid)
        #expect(invoice.amountPaid == 12_100)
        #expect(invoice.totalExcludingTax == 10_000)
        #expect(invoice.parent?.subscriptionDetails?.subscription?.id == "sub_1")
        #expect(invoice.parent?.subscriptionDetails?.metadata == ["sale": "grant"])
        #expect(Stripe.Event(id: "evt_2", type: "other", created: 1, livemode: false).kind == nil)
    }

    @Test
    func `a signature is checked against a body without reading the body as an event`() {
        let body = Array("not json".utf8)
        let signature = Stripe.Webhook.Signature(of: body, stamp: "1765400000", secret: "whsec_a")

        #expect(throws: Never.self) { try signature.verify(body, secret: "whsec_a", at: 1_765_400_010) }
        #expect(throws: Stripe.Webhook.Failure.mismatch) { try signature.verify(body, secret: "whsec_b", at: 1_765_400_010) }
        #expect(throws: Stripe.Webhook.Failure.mismatch) { try signature.verify(body + [0x20], secret: "whsec_a", at: 1_765_400_010) }
        #expect(throws: Stripe.Webhook.Failure.stale) { try signature.verify(body, secret: "whsec_a", at: 1_765_400_301) }
        #expect(throws: Stripe.Webhook.Failure.unreadable) { try Stripe.Event(body) }
    }
}

extension Stripe.API.Test.Integration {
    @Test
    func `a request without a signature field, or with one that is no signature, is missing its signature`() throws {
        #expect(throws: Stripe.Webhook.Failure.missing) { try Stripe.Webhook.Signature(header: nil) }
        #expect(throws: Stripe.Webhook.Failure.missing) { try Stripe.Webhook.Signature(header: "v1=abc") }
        #expect(try Stripe.Webhook.Signature(header: "t=12,v1=abc") == .init(stamp: "12", codes: ["abc"]))
    }

    @Test
    func `the served fake answers the new calls as the implementation does`() async throws {
        let refunds = [Stripe.Refund(id: "re_1", status: .succeeded, paymentIntent: .id("pi_1")), Stripe.Refund(id: "re_2")]
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([.invented(1)], refunds: refunds, disputes: [.init(id: "dp_1")])))
        let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))

        #expect(try await Stripe.Refunds.List.walk(on: stripe.refunds, from: .init(limit: 1), limit: limit) == refunds)
        #expect(try await stripe.disputes.list(.init()).data == [.init(id: "dp_1")])
        #expect(try await stripe.checkout.sessions.update(id: "cs_test_1", .init(metadata: ["gift_wrapped": "true"])).metadata?["gift_wrapped"] == "true")
        #expect(try await stripe.billing.portal.sessions.create(.init(customer: "cus_1")).url.value == "https://billing.stripe.com/p/session/test_1")
        #expect(try await stripe.checkout.sessions.list(.init(status: .open)).data.isEmpty)
        let event = Stripe.Billing.Meter.Event.Create(name: "ai_search_api", payload: ["value": "25"], identifier: "identifier_123")
        #expect(try await stripe.billing.meter.events.create(event, key: nil).id == "identifier_123")
    }
}
