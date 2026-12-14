public import Byte
public import Coder
public import HTTP
public import HTTP_Router

extension Mailgun.Form {
    @frozen public struct Address: Sendable {
        public let name: String

        public init(_ name: String = "address") {
            self.name = name
        }
    }
}

extension Mailgun.Form.Address: HTTP.Body.Coder.`Protocol` {
    public typealias Input = [Byte]
    public typealias Output = Email.Address
    public typealias Buffer = [Byte]
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public static var contentType: HTTP.MediaType { Mailgun.Form.contentType }

    public func parse(_ input: inout [Byte]) throws(HTTP.Router.Error) -> Email.Address {
        var address: Email.Address?
        for (name, value) in Mailgun.Form.pairs(input) {
            guard name == self.name else { throw .malformed }
            try Mailgun.Form.once(try Mailgun.Form.address(value), into: &address)
        }
        guard let address else { throw .malformed }
        input = []
        return address
    }

    public func serialize(_ output: Email.Address, into buffer: inout [Byte]) throws(HTTP.Router.Error) {
        buffer.append(contentsOf: Mailgun.Form.bytes([(name, output.description)]))
    }
}
