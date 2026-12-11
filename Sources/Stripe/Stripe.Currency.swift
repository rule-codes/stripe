public import Form
public import JSON

extension Stripe {
    @frozen public struct Currency: Hashable, Sendable {
        public let code: ISO.`4217`.Code

        public init(_ code: ISO.`4217`.Code) {
            self.code = code
        }
    }
}

extension Stripe.Currency: RawRepresentable {
    public init?(rawValue: String) {
        do throws(ISO.`4217`.Code.Error) {
            self.init(try ISO.`4217`.Code(rawValue))
        } catch {
            return nil
        }
    }

    public var rawValue: String { code.value.lowercased() }
}

extension Stripe.Currency: JSON.Coded, Form.Coded {}
