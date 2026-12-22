public import JSON

extension Stripe.Mode {
    @frozen public struct Flag: Sendable {
        @inlinable
        public init() {}
    }
}

extension Stripe.Mode.Flag: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Stripe.Mode
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    @inlinable
    public var shape: JSON.Shape { .boolean }

    @inlinable
    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Stripe.Mode {
        try JSON.Bool().parse(&input) ? .live : .test
    }

    @inlinable
    public func serialize(_ output: borrowing Stripe.Mode, into buffer: inout [UInt8]) throws(JSON.Error) {
        try JSON.Bool().serialize(output == .live, into: &buffer)
    }
}

extension Stripe.Mode: JSON.Coded {
    public typealias Codec = Flag

    @inlinable
    public static var coder: Flag { Flag() }
}

extension Stripe.Mode.Flag: Swift.Equatable {}
extension Stripe.Mode.Flag: Swift.Hashable {}
