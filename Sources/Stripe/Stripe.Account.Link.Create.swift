import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Account.Link {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var account: Stripe.Identifier<Stripe.Account>
        @Named("refresh_url")
        public var refresh: IETF.RFC.`3986`.URI
        @Named("return_url")
        public var back: IETF.RFC.`3986`.URI
        @Named("type")
        public var kind: Stripe.Account.Link.Kind

        public init(
            account: Stripe.Identifier<Stripe.Account>,
            refresh: IETF.RFC.`3986`.URI,
            back: IETF.RFC.`3986`.URI,
            kind: Stripe.Account.Link.Kind = .onboarding
        ) {
            self.account = account
            self.refresh = refresh
            self.back = back
            self.kind = kind
        }
    }
}
