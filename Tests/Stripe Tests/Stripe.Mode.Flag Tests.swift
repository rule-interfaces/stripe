import JSON
import Stripe
import Testing

@Suite
struct `Stripe.Mode.Flag Tests` {
    @Test
    func `the mode of an object is described to a schema as the boolean Stripe sends`() {
        #expect(Stripe.Mode.coder.shape == .boolean)
    }
}
