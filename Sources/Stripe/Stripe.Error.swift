public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(nulls: .omitted)
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        public var type: String
        public var code: String?
        public var message: String?
        public var param: String?

        public init(type: String, code: String? = nil, message: String? = nil, param: String? = nil) {
            self.type = type
            self.code = code
            self.message = message
            self.param = param
        }
    }
}
