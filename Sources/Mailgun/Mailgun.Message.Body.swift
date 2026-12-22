public import Byte
import Coder
import Form
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import IANA_Media_Types
import IETF_RFC_2045
import IETF_RFC_2183
import IETF_RFC_6838
import IETF_RFC_7578

extension Mailgun.Message {
    public struct Body: Sendable {
        public init() {}
    }
}

extension Mailgun.Message.Body: HTTP.Body.Coder.`Protocol` {
    public typealias Input = [Byte]
    public typealias Output = Mailgun.Message
    public typealias Buffer = [Byte]
    public typealias Failure = HTTP.Body.Multipart.Error
    public typealias Body = Never

    public static var contentType: HTTP.MediaType { .formData }

    public func parse(_ input: inout [Byte]) throws(Failure) -> Mailgun.Message {
        throw .boundary
    }

    public func serialize(_ output: Mailgun.Message, into buffer: inout [Byte]) throws(Failure) {
        _ = try encode(output, into: &buffer)
    }

    public func decode(_ input: inout [Byte], as mediaType: HTTP.MediaType) throws(Failure) -> Mailgun.Message {
        let decoded = try HTTP.Body.Multipart().decode(&input, as: mediaType)
        var message: Mailgun.Message
        do throws(Form.Error) {
            message = try Mailgun.Message.fields.parse(decoded.fields.map { Form.Pair($0.name, $0.value) })
        } catch {
            throw .malformed
        }
        var attachments: [Mailgun.Attachment] = []
        for file in decoded.files {
            var contentType: IETF.RFC.`6838`.MediaType?
            if let type = file.contentType {
                do throws(IETF.RFC.`6838`.MediaType.Error) {
                    contentType = try IETF.RFC.`6838`.MediaType(type.description)
                } catch {
                    throw .malformed
                }
            }
            attachments.append(
                Mailgun.Attachment(
                    filename: file.filename,
                    contentType: contentType,
                    bytes: file.content,
                    inline: file.fieldName == "inline"
                )
            )
        }
        message.attachments = attachments
        return message
    }

    public func encode(_ output: Mailgun.Message, into buffer: inout [Byte]) throws(Failure) -> HTTP.MediaType {
        var fields: [IETF.RFC.`7578`.Form.Data.Field] = []
        var files: [IETF.RFC.`7578`.Form.Data.File] = []
        do {
            for pair in try Mailgun.Message.fields.pairs(output) {
                fields.append(try IETF.RFC.`7578`.Form.Data.Field(name: pair.name, value: pair.value))
            }
            for attachment in output.attachments {
                guard let content = attachment.bytes else { throw Mailgun.Message.Body.Unreadable() }
                var contentType: IETF.RFC.`2045`.ContentType?
                if let text = attachment.contentType {
                    contentType = try IETF.RFC.`2045`.ContentType(text.description)
                }
                files.append(
                    try IETF.RFC.`7578`.Form.Data.File(
                        fieldName: attachment.inline ? "inline" : "attachment",
                        filename: attachment.filename,
                        contentType: contentType,
                        content: content
                    )
                )
            }
        } catch {
            throw .unprintable
        }
        return try HTTP.Body.Multipart().encode(IETF.RFC.`7578`.Form.Data.Decoded(fields: fields, files: files), into: &buffer)
    }
}

extension HTTP.Body {
    public static var message: HTTP.Body.Coded<Mailgun.Message.Body> {
        .init(.init())
    }
}

extension Mailgun.Message.Body: Swift.Equatable {}
extension Mailgun.Message.Body: Swift.Hashable {}
