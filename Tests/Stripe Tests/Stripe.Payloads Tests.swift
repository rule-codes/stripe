import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    static let session = """
        {"id":"cs_test_a1","object":"checkout.session","after_expiration":null,"allow_promotion_codes":null,"amount_subtotal":500000,\
        "amount_total":605000,"automatic_tax":{"enabled":false,"liability":null,"status":null},"billing_address_collection":"required",\
        "cancel_url":"https://example.com/left","client_reference_id":null,"consent":null,"created":1800000000,"currency":"eur",\
        "custom_fields":[{"key":"company","label":{"custom":"Company","type":"custom"},"optional":false,\
        "text":{"default_value":null,"maximum_length":null,"minimum_length":null,"value":"Example B.V."},"type":"text"}],\
        "customer":"cus_1","customer_creation":"always","customer_details":{"address":{"city":null,"country":"NL","line1":null,\
        "line2":null,"postal_code":null,"state":null},"email":"buyer@example.com","name":"A. Buyer","phone":null,"tax_exempt":"none",\
        "tax_ids":[]},"customer_email":null,"expires_at":1800086400,"invoice":null,"livemode":false,"locale":null,\
        "metadata":{"plan":"small"},"mode":"payment","payment_intent":"pi_1","payment_link":null,"payment_status":"paid",\
        "status":"complete","submit_type":null,"subscription":null,"success_url":"https://example.com/thanks?s={CHECKOUT_SESSION_ID}",\
        "total_details":{"amount_discount":0,"amount_shipping":0,"amount_tax":105000},"ui_mode":"hosted","url":null}
        """

    @Test
    func `a session as Stripe sends it is read, with its nulls and the members nobody reads`() throws {
        let session = try Stripe.Checkout.Session(jsonString: Self.session)

        #expect(session.id == "cs_test_a1")
        #expect(session.url == nil)
        #expect(session.paymentLink == nil)
        #expect(session.subscription == nil)
        #expect(session.customer?.id == "cus_1")
        #expect(session.paymentIntent?.id == "pi_1")
        #expect(session.customerDetails == .init(email: "buyer@example.com", name: "A. Buyer"))
        #expect(session.totalDetails?.amountTax == 105_000)
        #expect(session.currency?.code == .eur)
        #expect(session.customFields == [.init(key: "company", text: .init(value: "Example B.V."))])
        #expect(Stripe.Mode(livemode: session.livemode) == .test)
    }

    @Test
    func `a session without metadata or custom fields is read as one with none`() throws {
        let bare = Self.session
            .replacing(#""metadata":{"plan":"small"}"#, with: #""metadata":null"#)
            .replacing(
                #""payment_intent":"pi_1""#,
                with: #""payment_intent":{"id":"pi_1","object":"payment_intent","latest_charge":{"id":"ch_1","object":"charge","refunded":true,"disputed":false,"amount":605000}}"#
            )
        let session = try Stripe.Checkout.Session(jsonString: bare)

        #expect(session.metadata == nil)
        #expect(session.paymentIntent?.object?.latestCharge?.object == .init(id: "ch_1", refunded: true, disputed: false))
    }

    @Test
    func `an event as Stripe sends it is read, and its object as a session`() throws {
        let body = """
            {"id":"evt_1","object":"event","api_version":"2025-03-31.basil","created":1800000001,"data":{"object":\(Self.session)},\
            "livemode":false,"pending_webhooks":1,"request":{"id":null,"idempotency_key":null},"type":"checkout.session.completed"}
            """
        let event = try Stripe.Event(Array(body.utf8))

        #expect(event.kind == .completed)
        #expect(try event.object(Stripe.Checkout.Session.self).id == "cs_test_a1")
        #expect(event.data.object.json["metadata"]["plan"] == "small")
    }

    @Test
    func `an invoice is read in the shape of either version`() throws {
        let basil = """
            {"id":"in_1","object":"invoice","amount_due":605000,"amount_paid":605000,"currency":"eur","customer":"cus_1",\
            "parent":{"quote_details":null,"subscription_details":{"metadata":{"sale":"a"},"subscription":"sub_1"},"type":"subscription_details"},\
            "total":605000,"total_excluding_tax":500000}
            """
        let acacia = """
            {"id":"in_2","object":"invoice","amount_paid":605000,"currency":"eur","subscription":"sub_2",\
            "subscription_details":{"metadata":null},"total_excluding_tax":null}
            """
        let alone = #"{"id":"in_3","amount_paid":100,"currency":"usd","parent":null,"subscription":null,"subscription_details":null}"#

        let first = try Stripe.Invoice(jsonString: basil)
        #expect(first.parent?.subscriptionDetails?.subscription?.id == "sub_1")
        #expect(first.parent?.subscriptionDetails?.metadata == ["sale": "a"])
        #expect(first.totalExcludingTax == 500_000)
        let second = try Stripe.Invoice(jsonString: acacia)
        #expect(second.subscription?.id == "sub_2")
        #expect(second.subscriptionDetails?.metadata == nil)
        #expect(second.totalExcludingTax == nil)
        #expect(try Stripe.Invoice(jsonString: alone).parent == nil)
    }

    @Test
    func `refunds, disputes, a subscription and a portal session are read as Stripe sends them`() throws {
        let refunds = """
            {"object":"list","data":[{"id":"re_1","object":"refund","amount":605000,"charge":{"id":"ch_1","object":"charge","refunded":true,\
            "disputed":false},"created":1800000002,"currency":"eur","metadata":{},"payment_intent":"pi_1","reason":null,"status":"succeeded"},\
            {"id":"re_2","object":"refund","charge":"ch_2","payment_intent":null,"status":null}],"has_more":false,"url":"/v1/refunds"}
            """
        let list = try Stripe.List<Stripe.Refund>(jsonString: refunds)
        #expect(list.data.map(\.status) == [.succeeded, nil])
        #expect(list.data.first?.charge?.object?.refunded == true)
        #expect(list.data.last?.charge?.id == "ch_2")

        let disputes =
            #"{"object":"list","data":[{"id":"dp_1","object":"dispute","amount":605000,"charge":"ch_1","payment_intent":"pi_1","status":"needs_response"}],"has_more":true,"url":"/v1/disputes"}"#
        #expect(try Stripe.List<Stripe.Dispute>(jsonString: disputes).data.first?.paymentIntent?.id == "pi_1")

        let subscription = #"{"id":"sub_1","object":"subscription","cancel_at":null,"customer":"cus_1","metadata":{"sale":"a"},"status":"canceled"}"#
        #expect(try Stripe.Subscription(jsonString: subscription).metadata == ["sale": "a"])

        let portal = """
            {"id":"bps_1","object":"billing_portal.session","configuration":"bpc_1","created":1800000003,"customer":"cus_1","flow":null,\
            "livemode":false,"locale":null,"on_behalf_of":null,"return_url":"https://example.com/account","url":"https://billing.stripe.com/p/session/test_1"}
            """
        #expect(try Stripe.Billing.Portal.Session(jsonString: portal).url.value == "https://billing.stripe.com/p/session/test_1")
    }

    @Test
    func `a form body escapes what a form reader would take as a separator or a space`() throws {
        var create = Stripe.Checkout.Session.Create.invented
        create.metadata = ["holder": "a+b@example.com", "label": "A & B = C"]
        let request = try Stripe.API.router.request(for: .checkout(.sessions(.create(create, key: nil))))
        let body = text(request.content)

        #expect(body.contains("metadata%5Bholder%5D=a%2Bb%40example.com"))
        #expect(body.contains("metadata%5Blabel%5D=A%20%26%20B%20%3D%20C") || body.contains("metadata%5Blabel%5D=A+%26+B+%3D+C"))
        #expect(body.contains("success_url=https%3A%2F%2F"))
    }
}
