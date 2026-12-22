import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Mailgun.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Mailgun.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Mailgun.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Mailgun.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let refusal: Mailgun.Error?
        do throws(JSON.Error) {
            refusal = try input.content.map { content throws(JSON.Error) in try Mailgun.Error.coder.parse(content.span) }
        } catch {
            refusal = nil
        }
        input.content = nil
        return .refused(refusal, input.status)
    }

    public func serialize(_ output: Mailgun.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        buffer.status = status
        buffer.headers.remove(.contentType)
        guard let error else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Mailgun.Error.coder.serialize(error, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Mailgun.Failure.Refusal: Swift.Equatable {}
extension Mailgun.Failure.Refusal: Swift.Hashable {}
