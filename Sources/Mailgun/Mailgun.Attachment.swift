import Byte
import Coder_Macros
import IETF_RFC_4648
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(nulls: .omitted)
    @frozen public struct Attachment: JSON.Coded, Hashable, Sendable {
        public var filename: String
        public var contentType: String?
        public var base64: String
        @Absent(false)
        public var inline: Bool

        public init(filename: String, contentType: String? = nil, base64: String, inline: Bool = false) {
            self.filename = filename
            self.contentType = contentType
            self.base64 = base64
            self.inline = inline
        }

        public init(filename: String, contentType: String? = nil, bytes: [UInt8], inline: Bool = false) {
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
