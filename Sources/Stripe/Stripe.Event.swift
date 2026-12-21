import Byte
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake)
    @frozen public struct Event: JSON.Coded, Hashable, Sendable {
        public var id: String
        public var type: String
        public var created: Int64
        public var livemode: Stripe.Mode
        public var data: Data

        public init(id: String, type: String, created: Int64, livemode: Stripe.Mode, data: Data = Data(object: .init(.object([])))) {
            self.id = id
            self.type = type
            self.created = created
            self.livemode = livemode
            self.data = data
        }
    }
}

extension Stripe.Event {
    public var kind: Kind? { Kind(rawValue: type) }

    public func object<Object: JSON.Coded>(_ type: Object.Type = Object.self) throws(JSON.Error) -> Object {
        let bytes = JSON.Encode.encode(data.object.json.value).map { Byte($0) }
        return try Object.coder.parse(bytes.span)
    }
}

extension Stripe.Event {
    public init(_ body: [UInt8]) throws(Stripe.Webhook.Failure) {
        do throws(JSON.Error) {
            self = try body.span.bytes { (bytes: borrowing Swift.Span<Byte>) throws(JSON.Error) in try Stripe.Event.coder.parse(bytes) }
        } catch {
            throw .unreadable
        }
    }
}
