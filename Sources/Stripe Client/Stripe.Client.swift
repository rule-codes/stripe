import Byte
public import HTTP
public import HTTP_Client
public import IETF_RFC_3986
import IETF_RFC_9110
import JSON
public import Stripe_API
import WHATWG_URL_Form_Encoding

extension Stripe {
    public struct Client: Sendable {
        public let key: String
        public let client: HTTP.Client

        public init(key: String, client: HTTP.Client) {
            self.key = key
            self.client = client
        }
    }
}

extension Stripe.Client {
    public func open(_ session: Stripe.API.Checkout.Session.Create) async throws(Failure) -> IETF.RFC.`3986`.URI {
        try await address(posting: session.form, to: Stripe.API.Checkout.Session.path)
    }

    public func open(_ session: Stripe.API.Billing.Portal.Session) async throws(Failure) -> IETF.RFC.`3986`.URI {
        try await address(posting: session.form, to: Stripe.API.Billing.Portal.Session.path)
    }

    static func request(posting form: [(String, String)], to path: String, key: String) throws(Failure) -> IETF.RFC.`9110`.Message.Request<[Byte]> {
        var headers = IETF.RFC.`9110`.Message.Headers()
        do throws(IETF.RFC.`9110`.Field.Error) {
            headers.append(try .init(name: "Authorization", value: "Bearer \(key)"))
            headers.append(try .init(name: "Content-Type", value: "application/x-www-form-urlencoded"))
        } catch {
            throw .unsendable
        }
        let resource: IETF.RFC.`3986`.URI
        do throws(IETF.RFC.`3986`.Error) {
            resource = try IETF.RFC.`3986`.URI("https://" + Stripe.API.host + path)
        } catch {
            throw .unsendable
        }
        return .init(method: .post, target: .resource(resource), headers: headers, content: [Byte](utf8: WHATWG.Form_URL_Encoded.serialize(form)))
    }

    func address(posting form: [(String, String)], to path: String) async throws(Failure) -> IETF.RFC.`3986`.URI {
        let request = try Self.request(posting: form, to: path, key: key)
        let response: IETF.RFC.`9110`.Message.Response<[Byte]>
        do throws(HTTP.Client.Error) {
            response = try await client.send(request)
        } catch {
            throw .unreachable
        }
        guard response.status.code == 200 else { throw .refused(response.status) }
        let json: JSON
        do throws(JSON.Error) {
            json = try JSON.parse(response.content ?? [])
        } catch {
            throw .malformed
        }
        guard let address = Stripe.API.address(json["url"]), address.scheme?.value == "https" else { throw .malformed }
        return address
    }
}
