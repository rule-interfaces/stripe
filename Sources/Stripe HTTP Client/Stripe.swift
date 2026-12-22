#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Stripe

    extension Stripe {
        public static func client(
            key: String,
            version: Stripe.Version,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: key)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return
                try client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.stripe.com"))
                .bearer(bearer)
                .header(IETF.RFC.`9110`.Field(name: Stripe.Version.field, value: try .init(version.description)))
        }
    }
#endif
