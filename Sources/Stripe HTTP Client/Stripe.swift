#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Stripe

    extension Stripe {
        public static func client(
            key: String,
            version: Stripe.Version,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.stripe.com"))
                .bearer(key)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Stripe-Version"), value: try .init(version.description)))
        }
    }
#endif
