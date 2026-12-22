import HTTP_Router
import HTTP_Router_Interface
import Stripe
import Testing

@Suite
struct `Stripe.Failure+HTTP.Failure Tests` {
    struct Down: Swift.Error {}

    @Test(.timeLimit(.minutes(1)))
    func `a call Stripe never answered fails apart from one whose answer cannot be read`() async {
        let down = Stripe.API(sending: { _ throws(Down) in throw Down() })
        let garbled = Stripe.API(sending: { _ in HTTP.Router.Response(status: .ok) })

        await #expect(throws: Stripe.Failure.unreachable) { try await down.checkout.sessions.retrieve(id: "cs_test_1", expand: []) }
        await #expect(throws: Stripe.Failure.unreadable) { try await garbled.checkout.sessions.retrieve(id: "cs_test_1", expand: []) }
    }
}
