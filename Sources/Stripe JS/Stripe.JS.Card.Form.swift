#if JS
    public import HTML_Site
    public import Stripe

    extension Stripe.JS.Card {
        public struct Form<Fields: HTML.View> {
            public let action: String
            public let card: Stripe.JS.Card
            public let fields: Fields

            public init(action: String, _ card: Stripe.JS.Card, @HTML.Builder fields: () -> Fields) {
                self.action = action
                self.card = card
                self.fields = fields()
            }
        }
    }

    extension Stripe.JS.Card.Form: Sendable where Fields: Sendable {}

    extension Stripe.JS.Card.Form: HTML.View {
        public var body: some HTML.View {
            HTML.form {
                HTML.div { HTML.Empty() }
                    .attribute(Stripe.JS.Card.Hook.mount, "")
                HTML.Tag.Element(for: WHATWG.HTML.Input.Element.self) { HTML.Empty() }
                    .attribute("type", "hidden")
                    .attribute("name", card.field)
                if let field = card.mode.field {
                    HTML.Tag.Element(for: WHATWG.HTML.Input.Element.self) { HTML.Empty() }
                        .attribute("type", "hidden")
                        .attribute("name", field)
                }
                fields
            }
            .attribute("method", "post")
            .attribute("action", action)
            .attribute(Stripe.JS.Card.Hook.key, card.key)
            .attribute(Stripe.JS.Card.Hook.field, card.field)
            .attribute(Stripe.JS.Card.Hook.failure, card.failure)
            .attribute(Stripe.JS.Card.Hook.mode, card.mode.name)
            .attribute(Stripe.JS.Card.Hook.intent, card.mode.field)
            HTML.script { Stripe.JS.Card.Script.source }
        }
    }
#endif
