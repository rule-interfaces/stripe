public import IETF_RFC_9110
import Signature
import Signature_Timestamped

extension Stripe.Webhook {
    @frozen public struct Signature: Hashable, Sendable {
        public let stamp: String
        public let codes: [String]

        public init(stamp: String, codes: [String]) {
            self.stamp = stamp
            self.codes = codes
        }
    }
}

extension Stripe.Webhook.Signature {
    public init(of body: [UInt8], stamp: String, secret: String) {
        self.init(stamp: stamp, codes: Signature::Signature.Timestamped(of: body, moment: stamp, secret: secret).codes)
    }

    public init(header: String?) throws(Stripe.Webhook.Failure) {
        guard let signature = header.flatMap({ Stripe.Webhook.Signature($0) }) else { throw .missing }
        self = signature
    }

    public func verify(_ body: [UInt8], secret: String, at seconds: Int64, tolerance: Int64 = 300) throws(Stripe.Webhook.Failure) {
        guard let sent = Int64(stamp) else { throw .missing }
        guard Signature::Signature.Timestamped(moment: stamp, codes: codes).signs(body, secret: secret) else {
            throw .mismatch
        }
        guard Signature::Signature.Timestamped.isWithin(tolerance, sent, of: seconds) else { throw .stale }
    }
}

extension Stripe.Webhook.Signature: LosslessStringConvertible {
    public init?(_ description: String) {
        guard let read = Signature::Signature.Timestamped(description),
            read.moment.utf8.allSatisfy({ $0 >= 0x30 && $0 <= 0x39 })
        else { return nil }
        self.init(stamp: read.moment, codes: read.codes)
    }

    public var description: String {
        Signature::Signature.Timestamped(moment: stamp, codes: codes).description
    }
}

extension Stripe.Webhook.Signature {

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Stripe-Signature") }
}
