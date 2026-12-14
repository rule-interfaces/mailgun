public import Byte
public import HTTP
public import HTTP_Router
import WHATWG_URL_Form_Encoding

extension Mailgun {
    @frozen public enum Form {}
}

extension Mailgun.Form {
    public static var contentType: HTTP.MediaType { HTTP.MediaType("application", "x-www-form-urlencoded") }

    public static func pairs(_ bytes: [Byte]) -> [(String, String)] {
        WHATWG.Form_URL_Encoded.parse(String(decoding: bytes.map(\.bitPattern), as: UTF8.self))
    }

    public static func bytes(_ pairs: [(String, String)]) -> [Byte] {
        WHATWG.Form_URL_Encoded.serialize(pairs).utf8.map(Byte.init(bitPattern:))
    }

    public static func flag(_ value: Bool) -> String {
        value ? "yes" : "no"
    }

    public static func flag(_ text: String) throws(HTTP.Router.Error) -> Bool {
        switch text {
        case "yes", "true": return true
        case "no", "false": return false
        default: throw .malformed
        }
    }

    public static func address(_ text: String) throws(HTTP.Router.Error) -> Email.Address {
        do {
            return try Email.Address(text)
        } catch {
            throw .malformed
        }
    }

    public static func once<Value>(_ value: Value, into slot: inout Value?) throws(HTTP.Router.Error) {
        guard slot == nil else { throw .malformed }
        slot = value
    }
}
