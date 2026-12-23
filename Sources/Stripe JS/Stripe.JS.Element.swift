#if JS
    public import HTML_Site
    public import Stripe

    extension Stripe.JS {
        public struct Element: Sendable, Hashable {
            public init() {}
        }
    }

    extension Stripe.JS.Element: HTML.View {
        public var body: some HTML.View {
            HTML.Tag.Element(for: WHATWG.HTML.Script.Element.self) { HTML.Empty() }
                .attribute("src", Stripe.JS.address)
        }
    }
#endif
