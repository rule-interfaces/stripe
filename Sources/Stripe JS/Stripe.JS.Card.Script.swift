#if JS
    public import Stripe
    public import WHATWG_HTML

    extension Stripe.JS.Card {
        public enum Script {}
    }

    extension Stripe.JS.Card.Script {
        public static let source: WHATWG.HTML.Script.Text = #"""
            (() => {
              const d = document;
              const bind = (f) => {
                if (f.stripeCard || typeof Stripe !== "function") return;
                const at = (a) => f.getAttribute(a);
                const mount = f.querySelector("[data-stripe-card-mount]");
                if (!mount) return;
                const stripe = Stripe(at("data-stripe-card")), card = stripe.elements().create("card");
                card.mount(mount);
                f.stripeCard = card;
                let running = false;
                const failure = d.getElementById(at("data-stripe-card-failure") || "");
                const named = (n) => f.elements.namedItem(n || "");
                const busy = (on) => {
                  running = on;
                  f.querySelectorAll("button, input").forEach((b) => { if (b.type === "submit") b.disabled = on; });
                };
                const show = (m) => {
                  if (!failure) return;
                  if (typeof m === "string") failure.textContent = m;
                  failure.hidden = m === "";
                };
                const fail = (m) => { show(m); busy(false); };
                const send = () => HTMLFormElement.prototype.submit.call(f);
                card.on("change", (e) => show(e.error ? e.error.message : ""));
                const answered = (r) => r.json().then((a) => {
                  if (typeof a["error"] === "string") { fail(a["error"]); return; }
                  if (a["action"]) {
                    return stripe.confirmCardPayment(a["client_secret"]).then((c) => {
                      if (c.error) { fail(c.error.message); return; }
                      const intent = named(at("data-stripe-card-intent"));
                      if (intent) intent.value = (c.paymentIntent && c.paymentIntent.id) || a["id"] || "";
                      send();
                    });
                  }
                  if (typeof a["address"] === "string") { location.assign(a["address"]); return; }
                  fail();
                });
                f.addEventListener("submit", (e) => {
                  e.preventDefault();
                  if (running) return;
                  busy(true);
                  show("");
                  stripe.createPaymentMethod({ type: "card", card })
                    .then((p) => {
                      if (p.error) { fail(p.error.message); return; }
                      const field = named(at("data-stripe-card-field"));
                      if (field) field.value = p.paymentMethod.id;
                      if (at("data-stripe-card-mode") !== "confirm") { send(); return; }
                      const url = new URL(at("action") || "", location.href).href;
                      return fetch(url, { method: "POST", body: new URLSearchParams(new FormData(f)), headers: { Accept: "application/json" }, credentials: "same-origin" })
                        .then(answered);
                    })
                    .catch(() => fail());
                });
              };
              d.querySelectorAll("form[data-stripe-card]").forEach(bind);
            })();
            """#
    }
#endif
