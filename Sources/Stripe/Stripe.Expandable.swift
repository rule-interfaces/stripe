public import JSON

extension Stripe {
    @frozen public enum Expandable<Object: JSON.Coded & Identifiable & Hashable & Sendable>: Hashable, Sendable
    where Object.ID: JSON.Coded & Hashable & Sendable {
        case id(Object.ID)
        indirect case object(Object)
    }
}

extension Stripe.Expandable {
    public var id: Object.ID {
        switch self {
        case .id(let id): id
        case .object(let object): object.id
        }
    }

    public var object: Object? {
        switch self {
        case .id: nil
        case .object(let object): object
        }
    }
}

extension Stripe.Expandable: JSON.Coded {
    public static var coder: Coder { .init() }
}
