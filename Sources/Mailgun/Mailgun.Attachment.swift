import Byte
import Coder_Macros
public import IETF_RFC_2183
import IETF_RFC_4648
public import IETF_RFC_6838
public import JSON
import JSON_IETF_RFC_2183
import JSON_IETF_RFC_6838
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Attachment: JSON.Coded, Hashable, Sendable {
        public var filename: IETF.RFC.`2183`.Filename
        public var contentType: IETF.RFC.`6838`.MediaType?
        public var base64: String
        @Absent(false)
        public var inline: Bool

        public init(filename: IETF.RFC.`2183`.Filename, contentType: IETF.RFC.`6838`.MediaType? = nil, base64: String, inline: Bool = false) {
            self.filename = filename
            self.contentType = contentType
            self.base64 = base64
            self.inline = inline
        }

        public init(filename: IETF.RFC.`2183`.Filename, contentType: IETF.RFC.`6838`.MediaType? = nil, bytes: [UInt8], inline: Bool = false) {
            self.filename = filename
            self.contentType = contentType
            self.base64 = bytes.map(Byte.init(bitPattern:)).base64.encoded()
            self.inline = inline
        }

        public var bytes: [UInt8]? {
            [Byte](base64Encoded: base64)?.map(\.bitPattern)
        }
    }
}
