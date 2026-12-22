import JSON
import Stripe
import Testing

@Suite
struct `Stripe.Event.Object.Coder Tests` {
    @Test
    func `an event's object is written back as the JSON it was read from`() throws {
        let text = #"{"id":"in_1","total":3600}"#
        let object = try Stripe.Event.Object.coder.parse(text)

        var bytes: [UInt8] = []
        try Stripe.Event.Object.coder.serialize(object, into: &bytes)

        #expect(String(decoding: bytes, as: UTF8.self) == text)
    }
}
