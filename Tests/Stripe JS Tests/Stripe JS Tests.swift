#if JS
    import HTML_Site
    import Stripe
    import Stripe_JS
    import Testing

    enum `Stripe JS Tests` {}

    extension `Stripe JS Tests` {
        @Suite enum Test {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }
    }

    extension `Stripe JS Tests`.Test.Unit {
        @Test func `The element loads Stripe.js from js.stripe.com v3`() throws {
            let element = try String(Stripe.JS.Element())
            #expect(element == #"<script src="https://js.stripe.com/v3/"></script>"#)
        }

        @Test func `A submit form carries its card in the hooks, then the script`() throws {
            let card = Stripe.JS.Card(key: "pk_test_1", field: "payment_method", failure: "card-failure", mode: .submit)
            let form = try String(
                Stripe.JS.Card.Form(action: "/pay", card) {
                    HTML.Site.Field(name: "plan", value: "pro")
                }
            )
            #expect(form.hasPrefix("<form"))
            #expect(form.contains(#"method="post""#))
            #expect(form.contains(#"action="/pay""#))
            #expect(form.contains(Stripe.JS.Card.Hook.key + #"="pk_test_1""#))
            #expect(form.contains(Stripe.JS.Card.Hook.field + #"="payment_method""#))
            #expect(form.contains(Stripe.JS.Card.Hook.failure + #"="card-failure""#))
            #expect(form.contains(Stripe.JS.Card.Hook.mode + #"="submit""#))
            #expect(!form.contains(Stripe.JS.Card.Hook.intent + "="))
            #expect(form.contains("<div " + Stripe.JS.Card.Hook.mount))
            #expect(form.contains(#"<input type="hidden" name="payment_method">"#))
            #expect(form.contains(#"<input type="hidden" name="plan" value="pro"></form>"#))
            #expect(form.hasSuffix("</form><script>" + Stripe.JS.Card.Script.source.rawValue + "</script>"))
        }

        @Test func `A confirm form names its second field`() throws {
            let card = Stripe.JS.Card(
                key: "pk_test_1",
                field: "payment_method",
                failure: "card-failure",
                mode: .confirm(field: "payment_intent")
            )
            let form = try String(Stripe.JS.Card.Form(action: "/pay", card) { HTML.Empty() })
            #expect(form.contains(Stripe.JS.Card.Hook.mode + #"="confirm""#))
            #expect(form.contains(Stripe.JS.Card.Hook.intent + #"="payment_intent""#))
            #expect(form.contains(#"<input type="hidden" name="payment_intent">"#))
        }

        @Test func `The script holds every hook, mode and answer key`() {
            let script = Stripe.JS.Card.Script.source.rawValue
            for name in [
                Stripe.JS.Card.Hook.key, Stripe.JS.Card.Hook.field, Stripe.JS.Card.Hook.failure,
                Stripe.JS.Card.Hook.mode, Stripe.JS.Card.Hook.intent,
                "[" + Stripe.JS.Card.Hook.mount + "]", "form[" + Stripe.JS.Card.Hook.key + "]",
                Stripe.JS.Card.Mode.confirmed, Stripe.JS.Card.Mode.submitted,
                Stripe.JS.Card.Answer.error, Stripe.JS.Card.Answer.action, Stripe.JS.Card.Answer.secret,
                Stripe.JS.Card.Answer.id, Stripe.JS.Card.Answer.address,
            ] {
                #expect(script.contains("\"" + name + "\""), "\(name)")
            }
        }
    }

    extension `Stripe JS Tests`.Test.`Edge Case` {
        @Test func `The mode names are distinct`() {
            #expect(Stripe.JS.Card.Mode.submit.name != Stripe.JS.Card.Mode.confirm(field: "x").name)
            #expect(Stripe.JS.Card.Mode.submit.field == nil)
        }
    }
#endif
