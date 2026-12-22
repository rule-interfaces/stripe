public import Email
public import Form
import IETF_RFC_6531
public import JSON

extension Stripe {
    @frozen public struct Contact: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Stripe.Contact {
    public init(_ address: Email.Address) {
        self.init(rawValue: address.address)
    }

    public var address: Email.Address? { Email.Address(self) }
}

extension Email.Address {
    init?(_ contact: Stripe.Contact) {
        do throws(IETF.RFC.`6531`.Mailbox.Error) {
            self = try Email.Address(contact.rawValue)
        } catch {
            return nil
        }
    }
}

extension Stripe.Contact: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Stripe.Contact: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Stripe.Contact: JSON.Coded, Form.Coded {}
