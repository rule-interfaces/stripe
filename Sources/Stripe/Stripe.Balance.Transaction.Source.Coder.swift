import Byte
public import JSON

extension Stripe.Balance.Transaction.Source {
    @frozen public struct Coder: Sendable {
        public init() {}
    }
}

extension Stripe.Balance.Transaction.Source.Coder: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Stripe.Balance.Transaction.Source
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Stripe.Balance.Transaction.Source {
        guard input.peek() != UInt8(ascii: "\"") else {
            return .id(try Stripe.Identifier<Stripe.Balance.Transaction.Source>.coder.parse(&input))
        }
        let json = try JSON.coder.parse(&input)
        let bytes = JSON.Encode.encode(json.value).map { Byte($0) }
        let object = Swift.String(json["object"] as JSON?)
        switch object {
        case "charge": return .charge(try Stripe.Charge.coder.parse(bytes.span))
        case "refund": return .refund(try Stripe.Refund.coder.parse(bytes.span))
        case "dispute": return .dispute(try Stripe.Dispute.coder.parse(bytes.span))

        default:
            guard let id = Swift.String(json["id"] as JSON?), let object else {
                return .id(try Stripe.Identifier<Stripe.Balance.Transaction.Source>.coder.parse(bytes.span))
            }
            return .other(.init(rawValue: id), object: object)
        }
    }

    public func serialize(_ output: Stripe.Balance.Transaction.Source, into buffer: inout [UInt8]) throws(JSON.Error) {
        var members: [UInt8] = []
        let object: String
        switch output {
        case .id(let id):
            return try Stripe.Identifier<Stripe.Balance.Transaction.Source>.coder.serialize(id, into: &buffer)

        case .other(let id, let object):
            buffer.append(contentsOf: "{\"object\":".utf8)
            try Swift.String.coder.serialize(object, into: &buffer)
            buffer.append(contentsOf: ",\"id\":".utf8)
            try Stripe.Identifier<Stripe.Balance.Transaction.Source>.coder.serialize(id, into: &buffer)
            return buffer.append(UInt8(ascii: "}"))

        case .charge(let charge):
            object = "charge"
            try Stripe.Charge.coder.serialize(charge, into: &members)

        case .refund(let refund):
            object = "refund"
            try Stripe.Refund.coder.serialize(refund, into: &members)

        case .dispute(let dispute):
            object = "dispute"
            try Stripe.Dispute.coder.serialize(dispute, into: &members)
        }
        buffer.append(contentsOf: "{\"object\":\"\(object)\",".utf8)
        buffer.append(contentsOf: members.dropFirst())
    }
}

extension Stripe.Balance.Transaction.Source: JSON.Coded {
    public static var coder: Coder { .init() }
}
