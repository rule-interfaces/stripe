import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Account {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Link: JSON.Coded, Hashable, Sendable {
        public var url: IETF.RFC.`3986`.URI
        public var created: Int64
        @Named("expires_at")
        public var expires: Int64

        public init(url: IETF.RFC.`3986`.URI, created: Int64, expires: Int64) {
            self.url = url
            self.created = created
            self.expires = expires
        }
    }
}
